"""First prime the service, then sample isolated 64-token worker forwards."""
from pathlib import Path
import service_trial

measure=service_trial.measure
def profile_forward(args,root,proc,url,start,profile):
    for wave in ('prime','capture'):
        if wave=='capture':
            (root/'profile-forward').touch()
        sub=root/wave
        sub.mkdir()
        measure(args,sub,proc,url,start,profile)

if __name__=='__main__':
    service_trial.measure=profile_forward
    service_trial.main()
