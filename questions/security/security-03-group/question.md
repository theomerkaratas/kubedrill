# User and group

Create a Pod `app` in Namespace `se03` (image `busybox:1.36`, command `sleep 1d`) that runs as UID `1500` and GID `2500`.

<details>
<summary>Hint 1</summary>

Both fields go into the same `securityContext`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: se03}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: app
      image: busybox:1.36
      command: [sleep, 1d]
  securityContext: {runAsUser: 1500, runAsGroup: 2500}
EOF
kubectl -n se03 wait --for=condition=Ready pod --all --timeout=180s
```

Without `runAsGroup` the primary group would have stayed 0, the root group.

</details>
