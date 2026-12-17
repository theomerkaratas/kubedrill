Every node reports facts about itself in `.status.nodeInfo`: kubelet version, OS image, kernel, container runtime.

```text
kubectl get nodes -o wide
kubectl get node NAME -o jsonpath='{.status.nodeInfo}'
```
