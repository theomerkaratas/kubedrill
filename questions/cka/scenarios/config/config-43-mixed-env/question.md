# Config and Secret together

Create Pod `both` in `config-43` (image `nginx:1.27-alpine`) which gets **all** keys of ConfigMap `public` and **all** keys of Secret `private` as environment variables.

<details>
<summary>Hint</summary>

`envFrom` with `configMapRef` and `secretRef`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: v1
kind: Pod
metadata: {name: both, namespace: config-43}
spec:
  terminationGracePeriodSeconds: 1
  containers:
    - name: web
      image: nginx:1.27-alpine
      envFrom: [{configMapRef: {name: public}}, {secretRef: {name: private}}]
YAML
kubectl -n config-43 wait --for=condition=Ready pod/both --timeout=180s
```

</details>
