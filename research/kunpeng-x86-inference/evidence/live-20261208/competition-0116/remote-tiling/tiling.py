"""Use the actual host-tiling flags of the installed build; write only private objects."""
import hashlib,json,shlex,subprocess
from pathlib import Path
src=Path("/vllm-workspace/vllm-ascend/csrc")
flags=next((src/"build/prepare_build/gmm").rglob("ophost_transformer_tiling_obj.dir/flags.make"))
params=[]
for kind in ("CXX_DEFINES","CXX_INCLUDES","CXX_FLAGS"):
    params+=shlex.split(next(s.split(" = ",1)[1] for s in flags.read_text().splitlines() if s.startswith(kind+" = ")))
unit=src/"gmm/grouped_matmul_swiglu_quant/op_host/grouped_matmul_swiglu_quant_tiling.cpp"
results=[]
for label,extra in (("stock",[]),("tuned",["-mtune=tsv110"])):
    cmd=["/usr/bin/c++",*params,*extra,"-c",str(unit),"-o",label+".o"]
    subprocess.run(cmd,check=True)
    obj=subprocess.check_output(["objdump","-d",label+".o"])
    content=obj[obj.index(b"Disassembly of section"):]
    results.append(dict(label=label,cmd=cmd,disassembly_sha256=hashlib.sha256(content).hexdigest()))
Path("comparison.json").write_text(json.dumps(results,indent=2))
