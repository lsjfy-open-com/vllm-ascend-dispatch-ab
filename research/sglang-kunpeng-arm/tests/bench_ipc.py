"""No-card measurement of the process-to-process messaging on Kunpeng.

sglang passes every request and every streaming step between processes over local sockets (HTTP <-> tokenizer manager
<-> scheduler <-> detokenizer), the way `sock_send` / `sock_recv` in managers/io_struct.py do it. None of it touches the
card. Measured here, with the same serialization library and socket types (push/pull) that sglang's send and receive functions use:
  - one-way delivery of a message between two local sockets (send + receive);
  - the serialization and deserialization alone.
Lower bounds: the real receiving process also pays for being woken up, which this does not include.
A watchdog ends the script after two minutes, so it can never hang.

Run (Kunpeng):   python bench_ipc.py
"""
import json
import pickle
import signal
import statistics
import threading
import time

import zmq

import msgspec

# The same serialization library sglang uses for its messages (managers/io_struct.py). Its decoder there is typed to
# sglang's own message classes, so plain dictionaries of the same shape stand in for the real messages.
ENCODER = msgspec.msgpack.Encoder()
DECODER = msgspec.msgpack.Decoder()


def msgpack_encode(obj):
    return ENCODER.encode(obj)


def msgpack_decode(data):
    return DECODER.decode(data)

signal.alarm(120)
CONTEXT = zmq.Context()
ENDPOINT = "ipc:///tmp/kp-sglang-bench-ipc.sock"


def med(fn, n=5000, repeat=5):
    out = []
    for _ in range(repeat):
        ts = []
        for _ in range(n):
            t = time.perf_counter()
            fn()
            ts.append((time.perf_counter() - t) * 1e6)
        out.append(statistics.median(ts))
    return round(min(out), 1), round(statistics.median(out), 1)


def emit(item, us):
    print(json.dumps({"tag": "ipc", "item": item, "us_min": us[0], "us_median": us[1]}), flush=True)


def message(bs, tokens=16):
    """Shaped like one streaming output: per-request ids, a few scalars and a small text piece per request."""
    return {
        "rids": [f"request-{i}" for i in range(bs)],
        "output_ids": [[i * 7 + t for t in range(tokens)] for i in range(bs)],
        "finished_reasons": [None] * bs,
        "completion_tokens": [tokens] * bs,
        "cached_tokens": [0] * bs,
        "output_strs": ["回答的一部分" * 2] * bs,
        "prompt_tokens": [64] * bs,
        "meta_info": [{"prompt_tokens": 64, "completion_tokens": tokens, "cached_tokens": 0} for _ in range(bs)],
    }


def main():
    receiver = CONTEXT.socket(zmq.PULL)
    receiver.setsockopt(zmq.RCVTIMEO, 10000)
    receiver.bind(ENDPOINT)
    sender = CONTEXT.socket(zmq.PUSH)
    sender.setsockopt(zmq.SNDTIMEO, 10000)
    sender.connect(ENDPOINT)
    time.sleep(0.5)
    ack = threading.Event()

    def receive():
        while True:
            msgpack_decode(receiver.recv())
            ack.set()

    threading.Thread(target=receive, daemon=True).start()

    def deliver(msg):
        ack.clear()
        sender.send(msgpack_encode(msg))
        if not ack.wait(10):
            raise TimeoutError("message was not delivered within 10 s")

    cases = (
        ("tiny message", {"rids": ["request-0"]}),
        ("streaming output, batch 1", message(1)),
        ("streaming output, batch 32", message(32)),
        ("new request, 64 input tokens", {"input_ids": list(range(64)), "rid": "request-0", "text": "请介绍一下鲲鹏处理器"}),
    )
    for name, msg in cases:
        for _ in range(20):
            deliver(msg)
        emit(f"send + receive, {name}", med(lambda: deliver(msg)))
        blob = msgpack_encode(msg)
        emit(f"serialization + deserialization only, {name} ({len(blob)} bytes)",
             med(lambda: msgpack_decode(msgpack_encode(msg))))
        emit(f"pickle + unpickle only, {name} ({len(pickle.dumps(msg, protocol=pickle.HIGHEST_PROTOCOL))} bytes)",
             med(lambda: pickle.loads(pickle.dumps(msg, protocol=pickle.HIGHEST_PROTOCOL))))
    sender.close()
    receiver.close()
    CONTEXT.term()
    print(json.dumps({"tag": "ipc", "item": "done"}), flush=True)


if __name__ == "__main__":
    main()
