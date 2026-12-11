"""On-card check of patches/0004: is the fused operator's result the same as what sglang computes today?

Needs an Ascend card. For a few shapes it computes, on the card, the two ways from the gate/up projection's output to
the down projection's result in an INT8 dynamic-quantized dense MLP:
  - today:     activation (npu_swiglu), then dynamic INT8 quantization in the linear layer (npu_dynamic_quant);
  - with 0004: both in one call (`npu_dequant_swiglu_quant`, activate_left=True, quant_mode=1).
Compared: the INT8 values, the per-token scales, and the down projection's final output (what matters for the
model). The operator is also called with its default left/right order to confirm that the patch's choice is the right
one. The 27B's intermediate size (17408) is included to find out whether the operator accepts it. Timings are
reported for each path.

Run (Kunpeng, with a card):   python card_check_patch_0004.py
"""
import json
import statistics
import time

import torch
import torch_npu  # noqa: F401

DEV = "npu:0"
results = []


def emit(**kw):
    print(json.dumps(kw, default=str), flush=True)


def timeit(fn, n=200):
    ts = []
    fn()
    torch.npu.synchronize()
    for _ in range(n):
        t = time.perf_counter()
        fn()
        ts.append((time.perf_counter() - t) * 1e6)
    torch.npu.synchronize()
    return round(statistics.median(ts), 1)


def main():
    emit(tag="env", torch=torch.__version__, torch_npu=torch_npu.__version__, device=torch.npu.get_device_name(0))
    g = torch.Generator().manual_seed(0)
    for rows, hidden, inter in ((1, 2560, 9216), (4, 2560, 9216), (64, 2560, 9216), (1024, 2560, 9216),
                                (1, 5120, 17408), (64, 5120, 17408)):
        gate_up = (torch.randn(rows, 2 * inter, generator=g) * 0.5).to(torch.bfloat16).to(DEV)
        # [input dimension, output dimension], as sglang's weight preparation does for this operator.
        weight = torch.randint(-64, 64, (inter, hidden), generator=g).to(torch.int8).to(DEV)
        weight_scale = torch.rand(hidden, generator=g).to(DEV) * 1e-3 + 1e-4

        def down(q, s):
            return torch_npu.npu_quant_matmul(q, weight, weight_scale, pertoken_scale=s.flatten(), output_dtype=torch.bfloat16)

        try:
            # Today's path.
            act_ref = torch_npu.npu_swiglu(gate_up, -1)
            q_ref, s_ref = torch_npu.npu_dynamic_quant(act_ref)
            out_ref = down(q_ref, s_ref)

            # With patch 0004.
            q_new, s_new = torch_npu.npu_dequant_swiglu_quant(gate_up, activate_left=True, quant_mode=1)
            out_new = down(q_new, s_new)

            # The operator's default order (SiLU on the right half), to confirm the patch's choice.
            q_other, s_other = torch_npu.npu_dequant_swiglu_quant(gate_up, quant_mode=1)
            torch.npu.synchronize()

            diff = (out_new.float() - out_ref.float()).abs()

            # Which of the two is closer to the exact result? The reference is computed on the CPU in 32-bit floats
            # from the same 16-bit input: the activation without rounding, then the down projection of that activation.
            gate_f = gate_up.cpu().float()
            exact = gate_f[:, :inter] * torch.sigmoid(gate_f[:, :inter]) * gate_f[:, inter:]
            w = weight.cpu().float() * weight_scale.cpu().float()
            exact_abs = exact.abs().mean().clamp(min=1e-9)
            today_deq = q_ref.cpu().float() * s_ref.cpu().float().reshape(-1, 1)
            fused_deq = q_new.cpu().float() * s_new.cpu().float().reshape(-1, 1)
            ideal = exact @ w
            ideal_abs = ideal.abs().mean().clamp(min=1e-9)
            emit(tag="compare", rows=rows, hidden=hidden, intermediate=inter,
                 int8_identical_fraction=round((q_new == q_ref).float().mean().item(), 6),
                 int8_max_abs_diff=(q_new.int() - q_ref.int()).abs().max().item(),
                 int8_shape=list(q_new.shape), int8_dtype=str(q_new.dtype),
                 scale_max_rel_diff=round(((s_new.float() - s_ref.float()).abs() / s_ref.float().clamp(min=1e-12)).max().item(), 8),
                 scale_shape=list(s_new.shape), scale_dtype=str(s_new.dtype),
                 projection_max_abs_diff=round(diff.max().item(), 6),
                 projection_max_diff_over_mean_abs=round((diff.max() / out_ref.float().abs().mean().clamp(min=1e-9)).item(), 6),
                 projection_mean_abs=round(out_ref.float().abs().mean().item(), 6),
                 activation_rel_err_today_vs_exact=round(((act_ref.cpu().float() - exact).abs().mean() / exact_abs).item(), 8),
                 activation_rel_err_fused_vs_exact=round(((fused_deq - exact).abs().mean() / exact_abs).item(), 8),
                 activation_rel_err_today_dequantized_vs_exact=round(((today_deq - exact).abs().mean() / exact_abs).item(), 8),
                 projection_rel_err_today_vs_exact=round(((out_ref.cpu().float() - ideal).abs().mean() / ideal_abs).item(), 8),
                 projection_rel_err_fused_vs_exact=round(((out_new.cpu().float() - ideal).abs().mean() / ideal_abs).item(), 8),
                 default_order_matches_today=bool(torch.equal(q_other, q_ref)),
                 default_order_int8_identical_fraction=round((q_other == q_ref).float().mean().item(), 6))
            emit(tag="timing", rows=rows, hidden=hidden, intermediate=inter,
                 today_activation_us=timeit(lambda: torch_npu.npu_swiglu(gate_up, -1)),
                 today_quant_us=timeit(lambda: torch_npu.npu_dynamic_quant(act_ref)),
                 fused_us=timeit(lambda: torch_npu.npu_dequant_swiglu_quant(gate_up, activate_left=True, quant_mode=1)),
                 note="host time to issue one call when the device is idle; includes the call, not the compute")
        except Exception as e:  # noqa: BLE001
            emit(tag="error", rows=rows, hidden=hidden, intermediate=inter, error=repr(e)[:500])
    emit(tag="done")


if __name__ == "__main__":
    main()
