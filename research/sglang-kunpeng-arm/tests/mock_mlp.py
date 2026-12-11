"""On the stand-in card: what the processor does per forward of one Qwen3.5 MLP block, unquantized and w8a8 quantized.

The block is sglang's real `Qwen2MoeMLP` with the real quantized linear method the Ascend backend selects for a ModelSlim
w8a8 model, built with real shapes. Two separate measurements, because the 16-bit matrix product is very slow on one
processor core (about 0.1 s per row) and would otherwise swamp everything:
  - `forward`: one forward is recorded (the stand-in computes it once), then replayed with nothing computed. The replay
    time is what the processor does per forward. The recording also lists, in order, every call of a card operator and
    every aten operator outside of them: on a real card each of those is one launch sent to the card.
  Weights are small (intermediate size 256): the replay time does not depend on shapes, and a real-size 16-bit matrix
  product takes seconds on one processor core.

Run (Kunpeng, no card):   python mock_mlp.py
"""
import json
import statistics
import sys
import time
import traceback

sys.path.insert(0, "/data/kp1207/sglang/tests")
import mock_card  # noqa: E402
import torch  # noqa: E402

mock_card.install()
torch.set_num_threads(1)
from sglang.srt.distributed.parallel_state import (  # noqa: E402
    init_distributed_environment,
    initialize_model_parallel,
    model_parallel_is_initialized,
)
from sglang.srt.layers.quantization.modelslim.modelslim import ModelSlimConfig  # noqa: E402
from sglang.srt.models.qwen2_moe import Qwen2MoeMLP  # noqa: E402

CFG = json.load(open("/mnt/moark-models/Qwen3.5-4B/config.json"))["text_config"]
SMALL = 256


def timed(fn, budget_s=1.0):
    """Median of repeated calls; the number of calls adapts to the budget."""
    fn()
    fn()
    ts = []
    end = time.perf_counter() + budget_s
    while time.perf_counter() < end or len(ts) < 5:
        t = time.perf_counter()
        fn()
        ts.append((time.perf_counter() - t) * 1e6)
    return round(statistics.median(ts), 1)


def init_single_process_dist():
    """Single process, no parallelism: the layers still need the parallel-state groups to exist. Same steps as
    sglang.test.layer_ut_utils.init_single_process_dist, which is not imported because it pulls in `datasets`."""
    import os

    os.environ.setdefault("MASTER_ADDR", "127.0.0.1")
    os.environ.setdefault("MASTER_PORT", "29677")
    os.environ.setdefault("RANK", "0")
    os.environ.setdefault("WORLD_SIZE", "1")
    os.environ.setdefault("LOCAL_RANK", "0")
    from sglang.srt.distributed import parallel_state
    from sglang.srt.runtime_context import SpawnRanks, get_parallel, publish, reset_context
    from sglang.srt.server_args import ServerArgs

    def publish_build_topology(**server_args_fields):
        reset_context()
        publish(ServerArgs(model_path="dummy", **server_args_fields), role="test", ranks=SpawnRanks(world_rank=0))
        if parallel_state._WORLD is not None:
            get_parallel().override_permanently(world_group=parallel_state._WORLD)

    init_distributed_environment(world_size=1, rank=0, local_rank=0, backend="gloo")
    if not model_parallel_is_initialized():
        publish_build_topology(tp_size=1, ep_size=1, pp_size=1)
        initialize_model_parallel(backend="gloo")


init_single_process_dist()


def build(quant, intermediate_size):
    torch.set_default_dtype(torch.bfloat16)
    mlp = Qwen2MoeMLP(hidden_size=CFG["hidden_size"], intermediate_size=intermediate_size,
                      hidden_act=CFG["hidden_act"], quant_config=quant, reduce_results=False,
                      prefix="model.layers.0.mlp", parallel_group="replicated")
    torch.set_default_dtype(torch.float32)
    gen = torch.Generator().manual_seed(0)
    with torch.no_grad():
        for _, param in mlp.named_parameters():
            param.requires_grad_(False)
            if param.dtype == torch.int8:
                param.copy_(torch.randint(-64, 64, param.shape, generator=gen))
            elif param.dtype == torch.float32:
                param.copy_(torch.rand(param.shape, generator=gen) * 1e-3 + 1e-4)
            else:
                param.copy_(torch.randn(param.shape, generator=gen).to(param.dtype) * 0.02)
    for layer in (mlp.gate_up_proj, mlp.down_proj):
        method = layer.quant_method
        if hasattr(method, "process_weights_after_loading"):
            method.process_weights_after_loading(layer)
    methods = {n: type(getattr(mlp, n).quant_method).__name__ for n in ("gate_up_proj", "down_proj")}
    return mlp, methods


def emit(**kw):
    print(json.dumps(kw, default=str), flush=True)


def measure(label, mlp, rows, intermediate_size):
    """One forward: what would be sent to the card, and how long the processor is busy with it when nothing is computed."""
    x = torch.randn(rows, CFG["hidden_size"]).to(torch.bfloat16)
    with torch.inference_mode(), mock_card.begin(record_pass=True):
        mlp(x)
    card, outside, inside = {}, 0, 0
    for kind, name, _, in_card in mock_card.trace:
        if kind == "card":
            card[name] = card.get(name, 0) + 1
        elif in_card:
            inside += 1
        else:
            outside += 1

    def replay():
        with torch.inference_mode(), mock_card.begin(record_pass=False):
            mlp(x)

    t_raw = timed(replay)
    per_step, per_entry = tracer_cost()
    steps = sum(card.values()) + outside
    # One more replay with a timestamp at every step, to see where the time on the processor goes.
    with torch.inference_mode(), mock_card.begin(record_pass=False, with_marks=True):
        mlp(x)
    mock_card.marks.append(time.perf_counter())
    replayed = [(kind, name) for kind, name, _, in_card in mock_card.trace if kind == "card" or not in_card]
    gaps = [round((b - a) * 1e6 - per_step, 1) for a, b in zip(mock_card.marks, mock_card.marks[1:])]
    before = [{"step": f"{kind}:{name}", "processor_us_before_it": gap}
              for (kind, name), gap in zip(replayed[1:], gaps)]
    emit(tag="forward", label=label, rows=rows, intermediate_size=intermediate_size,
         card_calls=sum(card.values()), card_calls_by_op=card, aten_launches_outside_card_operators=outside,
         aten_inside_card_operators_not_processor_work=inside, steps_replayed=steps,
         launches_per_forward=sum(card.values()) + outside,
         forward_us_raw=t_raw, tracer_us_per_step=per_step, tracer_us_per_entry=per_entry,
         forward_us_processor_only=round(t_raw - per_step * steps - per_entry, 1), time_before_each_step=before)


def tracer_cost():
    """What the mode itself costs: per step, and per entry (entering and leaving the `with` block). It is Python and
    has to be taken off the replay time."""
    a, b = torch.ones(16), torch.ones(16)

    def plain():
        a + b

    def one():
        with mock_card.begin(record_pass=False, passthrough=True):
            a + b

    def two():
        with mock_card.begin(record_pass=False, passthrough=True):
            a + b
            a + b

    per_step = timed(two, 0.5) - timed(one, 0.5)
    per_entry = timed(one, 0.5) - timed(plain, 0.5) - per_step
    return round(per_step, 2), round(per_entry, 2)


def main():
    cases = (("bf16, not quantized", None),
             ("w8a8 int8 dynamic, ModelSlim format (the 27B)",
              ModelSlimConfig.from_config({"model.layers.0.mlp.gate_up_proj.weight": "W8A8_DYNAMIC",
                                           "model.layers.0.mlp.gate_up_proj.weight_scale": "FLOAT32",
                                           "model.layers.0.mlp.down_proj.weight": "W8A8_DYNAMIC",
                                           "model.layers.0.mlp.down_proj.weight_scale": "FLOAT32"})))
    for label, quant in cases:
        try:
            mlp, methods = build(quant, SMALL)
            emit(tag="built", label=label, quant_methods=methods, intermediate_size=SMALL)
            for rows in (1, 4, 64):
                measure(label, mlp, rows, SMALL)
        except Exception as error:  # noqa: BLE001
            emit(tag="error", label=label, error=repr(error)[:600], where=traceback.format_exc()[-2600:])
    emit(tag="done")


if __name__ == "__main__":
    main()
