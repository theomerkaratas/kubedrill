`kubectl logs` shows what the container wrote to stdout and stderr. It is plain text, so the usual tools work:

```text
kubectl logs POD | grep -i error
kubectl logs POD --tail=20
kubectl logs POD -f              follow
```
