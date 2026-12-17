# Where am I?

Create Pod `where` in `pods-35` (image `nginx:1.27-alpine`) with environment variable `NODE` containing the name of the node it runs on.

<details>
<summary>Hint</summary>

`valueFrom.fieldRef.fieldPath`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: v1
kind: Pod
metadata: {name: where, namespace: pods-35}
spec:
  terminationGracePeriodSeconds: 1
  containers:
    - name: web
      image: nginx:1.27-alpine
      env: [{name: NODE, valueFrom: {fieldRef: {fieldPath: spec.nodeName}}}]
YAML
kubectl -n pods-35 wait --for=condition=Ready pod/where --timeout=180s
```

</details>
