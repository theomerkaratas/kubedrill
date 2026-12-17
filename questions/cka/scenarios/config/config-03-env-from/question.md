# All keys as environment variables

ConfigMap `settings` exists in Namespace `cf03`. Create a Pod `app`, image `busybox:1.36`, command `sleep 1d`, which has **all its keys** as environment variables.

<details>
<summary>Hint 1</summary>

`envFrom` on the container.

</details>

<details>
<summary>Hint 2</summary>

`envFrom: [{configMapRef: {name: settings}}]`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: cf03}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: app
      image: busybox:1.36
      command: [sleep, 1d]
      envFrom: [{configMapRef: {name: settings}}]
EOF
kubectl -n cf03 wait --for=condition=Ready pod/app --timeout=180s
```

Verify with `kubectl -n cf03 exec app -- env`.

</details>
