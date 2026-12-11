"""Capture once with a local tokenizer, or replay a saved JSONL on another host."""
import json, sys
from urllib.request import Request, urlopen
url='http://127.0.0.1:30000'
params={'temperature':0,'max_new_tokens':16}
if sys.argv[1]=='--replay':
    rows=[json.loads(line) for line in open(sys.argv[2])]
else:
    from transformers import AutoTokenizer
    model=json.load(urlopen(url+'/get_model_info'))['tokenizer_path']
    tok=AutoTokenizer.from_pretrained(model,local_files_only=True)
    rows=[dict(prompt=p,input_ids=tok.encode(p),sampling_params=params) for p in
          ('The capital of France is','The largest planet in the solar system is','云南省的省会是','The city of Kunming is located in')]
for row in rows:
    body={k:row[k] for k in ('input_ids','sampling_params')}
    resp=json.load(urlopen(Request(url+'/generate',data=json.dumps(body).encode(),headers={'Content-Type':'application/json'}),timeout=60))
    print(json.dumps(dict(**body,prompt=row['prompt'],output_ids=resp['output_ids'],text=resp['text']),ensure_ascii=False),flush=True)
