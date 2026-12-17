# A ConfigMap that may not exist

Create a Pod `app` in Namespace `cf11` (image `busybox:1.36`, command `sleep 1d`) that loads env vars from ConfigMap `overrides` **if it exists**. It does not exist now, and the Pod must still start.

<details>
<summary>Hint 1</summary>

`envFrom[].configMapRef.optional`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: cf11}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: app
      image: busybox:1.36
      command: [sleep, 1d]
      envFrom:
        - configMapRef: {name: overrides, optional: true}
EOF
kubectl -n cf11 wait --for=condition=Ready pod --all --timeout=180s
```

Without `optional` it would sit in `CreateContainerConfigError`.

</details>
