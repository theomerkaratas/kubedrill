# A static Pod behind a NodePort

1. Create a static Pod on the control plane node: name `edge-status`, Namespace `hard-edge`, image `nginx:1-alpine`, label `app=edge-status`, memory request `32Mi`. File name `edge-status.yaml`
2. Expose it with a NodePort Service `edge-status` in the same Namespace, port `80`, node port `31733`
3. Write the name under which the Pod appears in the API into `/course/hard/7/pod-name`

<details>
<summary>Hint</summary>

The kubelet config names the manifest directory.

</details>

<details>
<summary>Show solution</summary>

```bash
cat > /etc/kubernetes/manifests/edge-status.yaml <<'EOF'
apiVersion: v1
kind: Pod
metadata:
  name: edge-status
  namespace: hard-edge
  labels: {app: edge-status}
spec:
  containers:
    - name: web
      image: nginx:1-alpine
      resources:
        requests: {memory: 32Mi}
EOF
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Service
metadata: {name: edge-status, namespace: hard-edge}
spec:
  type: NodePort
  selector: {app: edge-status}
  ports: [{port: 80, nodePort: 31733}]
EOF
for i in $(seq 60); do kubectl -n hard-edge get pod edge-status-cka-control-plane 2>/dev/null | grep -q Running && break; sleep 3; done
echo edge-status-cka-control-plane > /course/hard/7/pod-name
```

</details>
