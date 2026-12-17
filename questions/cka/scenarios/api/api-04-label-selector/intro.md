Flags of kubectl often become **query parameters**:

```text
kubectl get pods -l tier=db
   ══
.../pods?labelSelector=tier%3Ddb        %3D is an encoded =
```

curl can do the encoding for you: `-G --data-urlencode 'labelSelector=tier=db'`.
