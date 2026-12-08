from copy import copy
import service_trial as trial
measure = trial.measure
def waves(args, directory, proc, url, started, profile):
    for name, batch, rounds, trace in [('serial',1,8,False),('four',4,4,False),('profile',1,1,True)]:
        sub = directory / name
        sub.mkdir()
        window = copy(args)
        window.batch, window.rounds = batch, rounds
        measure(window, sub, proc, url, started, trace)
trial.measure = waves
if __name__ == '__main__':
    trial.main()
