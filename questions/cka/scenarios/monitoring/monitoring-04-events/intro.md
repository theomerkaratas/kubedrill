When a container never started, there are no logs to read. **Events** are where Kubernetes writes down what it tried:

```text
kubectl describe pod POD                         events at the bottom
kubectl get events --sort-by=.lastTimestamp      everything, newest last
```
