# Create a static Pod

On the control plane, create a **static Pod** named `nd01-web` in Namespace `default`, image `busybox:1.36`, command `sleep 1d`.

<details>
<summary>Hint 1</summary>

`kubectl run ... --dry-run=client -o yaml > /etc/kubernetes/manifests/nd01-web.yaml`

</details>

<details>
<summary>Show solution</summary>

```bash
cat > /etc/kubernetes/manifests/nd01-web.yaml <<'EOF'
apiVersion: v1
kind: Pod
metadata:
  name: nd01-web
  namespace: default
spec:
  containers:
    - name: app
      image: busybox:1.36
      command: [sleep, 1d]
EOF
for i in $(seq 60); do kubectl get pod nd01-web-cka-control-plane >/dev/null 2>&1 && break; sleep 2; done
```

You never applied anything. The kubelet noticed the file.

</details>
