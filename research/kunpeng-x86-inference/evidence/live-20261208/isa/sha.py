"""Interleave default and forced generic OpenSSL feature dispatch in fresh Python processes."""
import hashlib,json,os,statistics,subprocess,sys,time
if len(sys.argv)>1:
    data=bytes(1<<20)
    t=time.perf_counter()
    h=hashlib.sha256()
    for _ in range(96): h.update(data)
    print(json.dumps([96/(time.perf_counter()-t),h.hexdigest()]))
else:
    out=[]
    for masked in (False,True,True,False,True,False):
        env=os.environ.copy()
        if masked:env["OPENSSL_armcap"]="0"
        else:env.pop("OPENSSL_armcap",None)
        rate,digest=json.loads(subprocess.check_output([sys.executable,__file__,"child"],env=env))
        out.append(dict(masked=masked,MiB_s=rate,digest=digest))
    assert len({r["digest"] for r in out})==1
    print(json.dumps(out))
