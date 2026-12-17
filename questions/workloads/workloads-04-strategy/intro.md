Two numbers control how careful a rolling update is:

```text
maxSurge        how many EXTRA Pods may exist during the update
maxUnavailable  how many Pods may be MISSING during the update

maxSurge 1, maxUnavailable 0   start a new one first, then remove an old one
maxSurge 0, maxUnavailable 1   remove an old one first, then start a new one
```
