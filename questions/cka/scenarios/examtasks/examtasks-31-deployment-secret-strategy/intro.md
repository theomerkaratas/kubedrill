`maxUnavailable: 0` means an old Pod is only removed after a new one is ready, and `maxSurge: 1` allows that one extra Pod to exist. Together they give a rollout with no loss of capacity.
