Even `kubectl logs` is a GET:

```text
kubectl logs worker
   ══
GET /api/v1/namespaces/NS/pods/worker/log
```

It returns plain text instead of JSON.
