from pathlib import Path
from copy import copy
import multi_batch_trial
import service_trial

def measured(args, root, proc, url, started, profile):
    multi_batch_trial.measure_batches(args, root, proc, url, started, False)
    (root / "profile-forward").touch()
    diagnostic = root / "diagnostic"
    diagnostic.mkdir()
    probe = copy(args)
    probe.batch, probe.rounds = 1, 3
    multi_batch_trial.measure(probe, diagnostic, proc, url, started, False)

if __name__ == "__main__":
    service_trial.measure = measured
    service_trial.main()
