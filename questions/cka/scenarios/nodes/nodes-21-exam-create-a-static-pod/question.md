# Create a static Pod

Create a **static Pod** named `nx-status` on the control plane, in Namespace `default`, with image `nginx:1.27-alpine`.

<details>
<summary>Hint</summary>

The kubelet watches one directory for manifests.

</details>

<details>
<summary>Show solution</summary>

```bash
cat > /etc/kubernetes/manifests/nx-status.yaml <<'EOF'
apiVersion: v1
kind: Pod
metadata:
  name: nx-status
  namespace: default
spec:
  containers:
    - name: web
      image: nginx:1.27-alpine
EOF
```

</details>
