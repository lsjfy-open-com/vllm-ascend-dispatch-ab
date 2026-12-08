"""Client waves for the GDN host ledger: single request x20, four concurrent x6, no profiler."""
from copy import copy
import service_trial as trial
measure = trial.measure


def waves(args, directory, proc, url, started, profile):
    for name, batch, rounds in [('serial', 1, 20), ('four', 4, 6)]:
        sub = directory / name
        sub.mkdir()
        window = copy(args)
        window.batch, window.rounds = batch, rounds
        measure(window, sub, proc, url, started, False)


trial.measure = waves
if __name__ == '__main__':
    trial.main()
