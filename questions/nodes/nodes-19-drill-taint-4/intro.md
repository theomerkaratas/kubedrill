A taint keeps Pods away unless they tolerate it.

```text
kubectl taint node NODE key=value:EFFECT
EFFECT: NoSchedule | PreferNoSchedule | NoExecute
```
