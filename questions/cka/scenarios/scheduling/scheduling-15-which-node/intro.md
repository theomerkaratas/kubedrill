```text
kubectl get pods -o wide                        NODE column
kubectl get pod X -o jsonpath='{.spec.nodeName}'  just the name
```
