A **PodDisruptionBudget** limits how many Pods a voluntary disruption, such as `kubectl drain`, may take down at once.

```text
minAvailable: 2    evictions wait until 2 would still be running
```
