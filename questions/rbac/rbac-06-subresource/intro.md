Reading a Pod and reading a Pod's **logs** are two different permissions. Logs are a **subresource**, written with a slash:

```text
pods         the object
pods/log     kubectl logs
pods/exec    kubectl exec
```
