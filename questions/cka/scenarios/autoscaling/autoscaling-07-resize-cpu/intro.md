Since Kubernetes 1.35 **in-place Pod resize** is stable. Resources are changed through the `resize` subresource, and the Pod is not recreated:

```text
kubectl patch pod app --subresource resize -p '{"spec":{"containers":[{"name":"app","resources":{...}}]}}'
```
