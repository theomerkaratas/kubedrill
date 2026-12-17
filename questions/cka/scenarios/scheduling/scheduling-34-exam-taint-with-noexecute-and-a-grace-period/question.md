# Taint with NoExecute and a grace period

Create Pod `patient` in Namespace `sx-drain` (image `nginx:1.27-alpine`) which tolerates the taint `kubedrill.io/maintenance` with effect `NoExecute` (any value) for **300 seconds** before being evicted. No taint needs to be set.

<details>
<summary>Hint</summary>

`tolerationSeconds`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: patient, namespace: sx-drain}
spec:
  tolerations:
    - {key: kubedrill.io/maintenance, operator: Exists, effect: NoExecute, tolerationSeconds: 300}
  containers:
    - {name: web, image: "nginx:1.27-alpine"}
EOF
```

</details>
