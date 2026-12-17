# A static Pod

Create a **static Pod** on the control plane node: name `node-web`, Namespace `project-mole`, image `nginx:1-alpine`, with a CPU request of `25m` and a memory request of `40Mi`.

Its manifest file should be called `node-web.yaml`.

<details>
<summary>Hint</summary>

The kubelet watches a directory for manifests. Its config file says which one.

</details>

<details>
<summary>Show solution</summary>

```bash
cat > /etc/kubernetes/manifests/node-web.yaml <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: node-web, namespace: project-mole}
spec:
  containers:
    - name: web
      image: nginx:1-alpine
      resources:
        requests: {cpu: 25m, memory: 40Mi}
EOF
for i in $(seq 40); do kubectl -n project-mole get pod node-web-cka-control-plane 2>/dev/null | grep -q Running && break; sleep 3; done
```

</details>
