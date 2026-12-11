"""On-card check of patches/0001: is the fused operator's result the same as what sglang computes today?

Needs an Ascend card. For a few batch shapes it computes, on the card, the two paths a norm position can take before a
w8a8 projection, and compares them:
  - today:        add + norm in one operator call, then dynamic INT8 quantization in the linear layer (two calls);
  - with 0001:    add + norm + dynamic INT8 quantization in one call (`npu_add_rms_norm_dynamic_quant`).
  - with 0005:    the same quantized result also feeds a second, narrow projection (the linear-attention gate).
Compared: the INT8 values, the per-row scales, the residual handed on, and the projections' final outputs after the
quantized matmul (what matters for the model), with absolute and relative differences. Timings are reported for each
path. Shapes cover Qwen3.5-4B (hidden 2560) and the 27B (hidden 5120).

Run (Kunpeng, with a card):   python card_check_patch_0001.py
"""
import json
import statistics
import time

import torch
import torch_npu  # noqa: F401

DEV = "npu:0"
EPS = 1e-5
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


def add_rms_norm(x, residual, gamma):
    """torch_npu's add + RMS norm. Returns (norm output, sum). Handles either output layout."""
    out = torch_npu.npu_add_rms_norm(x, residual, gamma, EPS)
    if isinstance(out, (tuple, list)):
        return out[0], out[-1]
    return out, None


def main():
    emit(tag="env", torch=torch.__version__, torch_npu=torch_npu.__version__, device=torch.npu.get_device_name(0))
    g = torch.Generator().manual_seed(0)
    for rows, hidden in ((1, 2560), (4, 2560), (64, 2560), (1024, 2560), (1, 5120), (64, 5120)):
        x = torch.randn(rows, hidden, generator=g).to(torch.bfloat16).to(DEV)
        residual = torch.randn(rows, hidden, generator=g).to(torch.bfloat16).to(DEV)
        gamma = (1.0 + 0.2 * torch.randn(hidden, generator=g)).to(torch.bfloat16).to(DEV)
        # Stored as [input dimension, output dimension], as sglang's weight preparation does for this operator.
        weight = torch.randint(-64, 64, (hidden, hidden // 2), generator=g).to(torch.int8).to(DEV)
        weight_scale = torch.rand(hidden // 2, generator=g).to(DEV) * 1e-3 + 1e-4
        # Patch 0005: the norm output also feeds a second, narrow projection (the linear-attention gate).
        weight_ba = torch.randint(-64, 64, (hidden, hidden // 8), generator=g).to(torch.int8).to(DEV)
        weight_ba_scale = torch.rand(hidden // 8, generator=g).to(DEV) * 1e-3 + 1e-4

        try:
            # Today's path.
            y, summed = add_rms_norm(x, residual, gamma)
            q_ref, s_ref = torch_npu.npu_dynamic_quant(y)
            out_ref = torch_npu.npu_quant_matmul(q_ref, weight, weight_scale, pertoken_scale=s_ref.flatten(), output_dtype=torch.bfloat16)

            # With patch 0001: (layer input, residual, norm weight).
            fused = torch_npu.npu_add_rms_norm_dynamic_quant(x, residual, gamma, epsilon=EPS, output_mask=[True, False])
            q_new, s_new, summed_new = fused[0], fused[3], fused[2]
            out_new = torch_npu.npu_quant_matmul(q_new, weight, weight_scale, pertoken_scale=s_new.flatten(), output_dtype=torch.bfloat16)
            out_ba_ref = torch_npu.npu_quant_matmul(q_ref, weight_ba, weight_ba_scale, pertoken_scale=s_ref.flatten(), output_dtype=torch.bfloat16)
            out_ba_new = torch_npu.npu_quant_matmul(q_new, weight_ba, weight_ba_scale, pertoken_scale=s_new.flatten(), output_dtype=torch.bfloat16)

            # The same operator with its first two arguments swapped, to learn which one is the residual.
            swapped = torch_npu.npu_add_rms_norm_dynamic_quant(residual, x, gamma, epsilon=EPS, output_mask=[True, False])
            out_swapped = torch_npu.npu_quant_matmul(swapped[0], weight, weight_scale, pertoken_scale=swapped[3].flatten(), output_dtype=torch.bfloat16)
            torch.npu.synchronize()

            diff = (out_new.float() - out_ref.float()).abs()
            scale_rel = ((s_new.float() - s_ref.float()).abs() / s_ref.float().clamp(min=1e-12)).max()

            # Which of the two is closer to the exact result? The reference is computed on the CPU in 32-bit floats
            # from the same 16-bit inputs: the normalised sum without a 16-bit rounding, then the quantization.
            xf, rf, gf = x.cpu().float(), residual.cpu().float(), gamma.cpu().float()
            summed_f = xf + rf
            norm_f = summed_f * torch.rsqrt(summed_f.pow(2).mean(-1, keepdim=True) + EPS) * gf
            norm_16 = norm_f.to(torch.bfloat16).float()

            def quantize(t):
                sc = t.abs().amax(-1, keepdim=True) / 127.0
                return (t / sc.clamp(min=1e-12)).round().clamp(-127, 127).to(torch.int64), sc.flatten()

            q_exact, _ = quantize(norm_f)
            q_of_16, _ = quantize(norm_16)
            q_ref_l, q_new_l = q_ref.cpu().int().long(), q_new.cpu().int().long()
            ideal = norm_f @ (weight.cpu().float() * weight_scale.cpu().float())
            ideal_abs = ideal.abs().mean().clamp(min=1e-6)
            emit(tag="compare", rows=rows, hidden=hidden,
                 outputs_of_fused_op=len(fused),
                 int8_identical_fraction=round((q_new == q_ref).float().mean().item(), 6),
                 int8_max_abs_diff=(q_new.int() - q_ref.int()).abs().max().item(),
                 scale_max_rel_diff=round(scale_rel.item(), 8),
                 scale_shape=list(s_new.shape), scale_dtype=str(s_new.dtype),
                 residual_is_sum=bool(torch.equal(summed_new, summed)) if summed is not None else None,
                 projection_max_abs_diff=round(diff.max().item(), 6),
                 projection_mean_abs=round(out_ref.float().abs().mean().item(), 6),
                 projection_max_rel_diff=round((diff.max() / out_ref.float().abs().max().clamp(min=1e-6)).item(), 8),
                 second_projection_max_rel_diff=round(((out_ba_new.float() - out_ba_ref.float()).abs().max() / out_ba_ref.float().abs().max().clamp(min=1e-6)).item(), 8),
                 swapped_arguments_same=bool(torch.equal(out_swapped, out_new)),
                 int8_identical_when_swapped=round((swapped[0] == q_ref).float().mean().item(), 6),
                 today_equals_quantized_16bit_norm=round((q_ref_l == q_of_16).float().mean().item(), 6),
                 fused_equals_quantized_16bit_norm=round((q_new_l == q_of_16).float().mean().item(), 6),
                 int8_mean_abs_err_today_vs_exact=round((q_ref_l - q_exact).abs().float().mean().item(), 6),
                 int8_mean_abs_err_fused_vs_exact=round((q_new_l - q_exact).abs().float().mean().item(), 6),
                 int8_identical_to_exact_today=round((q_ref_l == q_exact).float().mean().item(), 6),
                 int8_identical_to_exact_fused=round((q_new_l == q_exact).float().mean().item(), 6),
                 projection_rel_err_today_vs_exact=round(((out_ref.cpu().float() - ideal).abs().mean() / ideal_abs).item(), 8),
                 projection_rel_err_fused_vs_exact=round(((out_new.cpu().float() - ideal).abs().mean() / ideal_abs).item(), 8))
            emit(tag="timing", rows=rows, hidden=hidden,
                 today_norm_us=timeit(lambda: add_rms_norm(x, residual, gamma)),
                 today_quant_us=timeit(lambda: torch_npu.npu_dynamic_quant(y)),
                 fused_us=timeit(lambda: torch_npu.npu_add_rms_norm_dynamic_quant(x, residual, gamma, epsilon=EPS, output_mask=[True, False])),
                 note="host time to issue one call when the device is idle; includes the call, not the compute")
        except Exception as e:  # noqa: BLE001
            emit(tag="error", rows=rows, hidden=hidden, error=repr(e)[:400])
    emit(tag="done")


if __name__ == "__main__":
    main()
