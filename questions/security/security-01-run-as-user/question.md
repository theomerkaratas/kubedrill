# Do not run as root

Create a Pod `app` in Namespace `se01` (image `busybox:1.36`, command `sleep 1d`) that runs as user ID `1000`.

<details>
<summary>Hint 1</summary>

`spec.securityContext.runAsUser`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: se01}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: app
      image: busybox:1.36
      command: [sleep, 1d]
  securityContext: {runAsUser: 1000}
EOF
kubectl -n se01 wait --for=condition=Ready pod --all --timeout=180s
```

Check it with `kubectl -n se01 exec app -- id`.

</details>
