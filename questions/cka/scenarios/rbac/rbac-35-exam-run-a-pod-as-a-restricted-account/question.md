# Run a Pod as a restricted account

Create ServiceAccount `offline` in Namespace `rx-batch` and Pod `cruncher` (image `busybox:1.36`, command `sleep 1d`) which runs as that ServiceAccount and has **no API token mounted**.

<details>
<summary>Hint</summary>

`automountServiceAccountToken: false`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n rx-batch create sa offline
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: cruncher, namespace: rx-batch}
spec:
  serviceAccountName: offline
  automountServiceAccountToken: false
  containers:
    - {name: c, image: "busybox:1.36", command: [sleep, 1d]}
EOF
```

</details>
