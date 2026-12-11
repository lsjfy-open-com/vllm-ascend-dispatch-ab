"""Patch 0005 on the stand-in card, in two parts.

Part A runs on any tree and reports one fact: does the tree recognise a ModelSlim-wrapped INT8 dynamic-quantized
projection (the form the offline w8a8 weights take) as "fusable"? Before 0005 the answer is no, which means patch
0001 stayed off for such weights.

Part B (only on a tree with 0005) checks the second half of the patch: the input norm of a linear-attention layer
feeds two projections (qkvz and the small ba gate). Before, the read stayed plain and each projection quantized the
input itself. With 0005 the read is fused when both projections are INT8 dynamic-quantized, and both take the same
(quantized, scale) pair. Checked: calls sent to the card (5 before, 3 after) and that both projections' outputs and
the residual handed on are the same.

The numerical behaviour of the real card operator still has to be compared on a card (card_check_patch_0001.py).

Run (Kunpeng, no card):   python test_patch_0005.py
"""
import sys
import traceback

sys.path.insert(0, "/data/kp1207/sglang/tests")
import mock_card  # noqa: E402
import torch  # noqa: E402

mock_card.install()
torch.set_num_threads(1)
import mock_mlp  # noqa: E402  (builds the single-process environment and offers `build`)
from sglang.srt.layers.quantization.modelslim.modelslim import ModelSlimConfig  # noqa: E402
from sglang.srt.models import qwen3_5  # noqa: E402

QUANT = ModelSlimConfig.from_config({f"model.layers.0.mlp.{n}.{k}": v for n in ("gate_up_proj", "down_proj")
                                     for k, v in (("weight", "W8A8_DYNAMIC"), ("weight_scale", "FLOAT32"))})
RESULTS = []


def check(name, ok, detail=""):
    RESULTS.append(dict(name=name, ok=bool(ok), detail=str(detail)[:300]))
    print(f"{'PASS' if ok else 'FAIL'}  {name}  {detail}", flush=True)


def reference_add_rms_norm_dynamic_quant(hidden, residual, gamma, *, epsilon=1e-6, output_mask=None, **_):
    """The stand-in's version of the fused operator: the same "add + norm" the unfused path uses (the kernel
    package's processor implementation), followed by its INT8 quantization. Using the same arithmetic on both sides
    means a difference can only come from the wiring, which is what is checked here without a card."""
    y, _, summed = mock_card._NATIVE["npu_add_rms_norm"][1](hidden, residual, gamma, epsilon)
    q, s = mock_card._NATIVE["npu_dynamic_quant"][1](y)
    return q, q, summed, s, s


def card_calls(fn):
    mock_card.call_log.clear()
    with torch.inference_mode(), mock_card.begin(record_pass=True):
        out = fn()
    names = [name.replace("npu_", "") for kind, name, _, _ in mock_card.trace if kind == "card"]
    return out, names


def main():
    fused_format = getattr(qwen3_5, "NPU_INT8_DYNAMIC_QUANT_FORMAT", None)
    detect = getattr(qwen3_5, "_npu_int8_dynamic_quant_format", None)
    qkvz, q_methods = mock_mlp.build(QUANT, mock_mlp.SMALL)
    qkvz = qkvz.gate_up_proj
    plain, p_methods = mock_mlp.build(None, mock_mlp.SMALL)
    plain = plain.gate_up_proj

    # Part A: is a ModelSlim-wrapped projection recognised?
    print(f"TREE {'with' if hasattr(qwen3_5, '_is_npu_int8_dynamic_quant') else 'without'} patch 0005", flush=True)
    print(f"QUANT METHODS quantized={q_methods} unquantized={p_methods}", flush=True)
    if detect is None or fused_format is None:
        print("TREE has no patch 0001 helper; nothing more to check here", flush=True)
        return
    detected = detect(qkvz)
    print(f"DETECT modelslim_int8={detected!r} unquantized={detect(plain)!r}", flush=True)
    check("a ModelSlim-wrapped INT8 dynamic-quantized projection is recognised (patch 0001 needs this)",
          detected == fused_format, repr(detected))
    check("an unquantized projection is not recognised", detect(plain) == "", repr(detect(plain)))
    if not hasattr(qwen3_5, "_is_npu_int8_dynamic_quant"):
        return

    # Part B: the linear-attention input norm feeding two projections.
    from sglang.srt.layers.layer_boundary.residual import add_norm  # noqa: E402
    from sglang.srt.layers.layernorm import GemmaRMSNorm  # noqa: E402

    mock_card.add_torch_ops_reference("npu", "npu_add_rms_norm_dynamic_quant", reference_add_rms_norm_dynamic_quant)
    ba, _ = mock_mlp.build(QUANT, mock_mlp.SMALL)
    ba = ba.gate_up_proj  # any second INT8 dynamic-quantized projection that reads the hidden size
    hidden_size = mock_mlp.CFG["hidden_size"]
    norm = GemmaRMSNorm(hidden_size, eps=mock_mlp.CFG.get("rms_norm_eps", 1e-5))
    with torch.no_grad():
        norm.weight.copy_(torch.randn(hidden_size) * 0.02)
        norm.requires_grad_(False)
        norm.refresh_gemma_weight()
    g = torch.Generator().manual_seed(0)
    real_is_npu = torch.Tensor.is_npu
    torch.Tensor.is_npu = property(lambda self: True)  # the stand-in keeps tensors on the processor
    try:
        for rows in (1, 4, 64):
            h = torch.randn(rows, hidden_size, generator=g).to(torch.bfloat16)
            r = torch.randn(rows, hidden_size, generator=g).to(torch.bfloat16)

            def both(quant_format):
                def fn():
                    x, residual = add_norm.NormQuantReadout().update_and_read(
                        add_norm.PlainAdd(), h, r, norm, quant_format)
                    return qkvz.quant_method.apply(qkvz, x, None), ba.quant_method.apply(ba, x, None), residual
                return fn

            out_plain, calls_plain = card_calls(both(""))
            out_fused, calls_fused = card_calls(both(fused_format))
            check(f"rows={rows}: plain read sends 5 calls",
                  calls_plain == ["add_rms_norm", "dynamic_quant", "quant_matmul", "dynamic_quant", "quant_matmul"],
                  calls_plain)
            check(f"rows={rows}: fused read sends 3 calls",
                  calls_fused == ["add_rms_norm_dynamic_quant", "quant_matmul", "quant_matmul"], calls_fused)
            diffs = [(a.float() - b.float()).abs().max().item() for a, b in zip(out_fused, out_plain)]
            # Where does a difference, if any, come from? Compare the read itself.
            # Information only: the same formula written out independently rounds a little differently.
            q_plain, s_plain = mock_card._NATIVE["npu_dynamic_quant"][1](norm(h, r)[0])
            summed = h.float() + r.float()
            y_ind = (summed * torch.rsqrt(summed.pow(2).mean(-1, keepdim=True) + norm.variance_epsilon)
                     * norm.gemma_weight.float()).to(torch.bfloat16)
            q_ind, s_ind = mock_card._NATIVE["npu_dynamic_quant"][1](y_ind)
            print(f"DIFF rows={rows} qkvz={diffs[0]:.4f} ba={diffs[1]:.4f} residual={diffs[2]:.4f}", flush=True)
            print(f"INFO rows={rows} an independently written formula for the norm changes {(q_ind != q_plain).sum().item()} "
                  f"of {q_ind.numel()} INT8 values, by at most {(q_ind.int() - q_plain.int()).abs().max().item()}; "
                  f"scale max rel difference {((s_ind.float() - s_plain.float()).abs() / s_plain.float().clamp(min=1e-12)).max().item():.3g}",
                  flush=True)
            check(f"rows={rows}: both projections' outputs and the residual are the same", max(diffs) == 0,
                  f"max abs difference {max(diffs):.6f}")

            def replay(quant_format):
                with torch.inference_mode(), mock_card.begin(record_pass=True):
                    both(quant_format)()  # record this variant, then time its replay alone

                def fn():
                    with torch.inference_mode(), mock_card.begin(record_pass=False):
                        both(quant_format)()
                return fn

            print(f"TIME rows={rows} plain {mock_mlp.timed(replay('')):.1f} us, "
                  f"fused {mock_mlp.timed(replay(fused_format)):.1f} us (one read plus two projections, nothing "
                  f"computed, includes the measuring mode)", flush=True)
    finally:
        torch.Tensor.is_npu = real_is_npu
    failed = [r["name"] for r in RESULTS if not r["ok"]]
    print(f"SUMMARY {len(RESULTS) - len(failed)} of {len(RESULTS)} checks passed" + (f"; failed: {failed}" if failed else ""),
          flush=True)


if __name__ == "__main__":
    try:
        main()
    except Exception:  # noqa: BLE001
        traceback.print_exc()
        print("SUMMARY crashed", flush=True)
