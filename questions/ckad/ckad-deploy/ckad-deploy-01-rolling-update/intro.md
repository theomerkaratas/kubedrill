A Deployment replaces Pods gradually. `maxSurge` is how many Pods may exist above the desired number, `maxUnavailable` how many may be missing. With `maxUnavailable: 0` the capacity never drops.
