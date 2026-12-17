# Guaranteed QoS

Create Pod `ledger` in Namespace `ox-qos` (image `nginx:1.27-alpine`) which is assigned the QoS class **Guaranteed**, using `100m` CPU and `128Mi` memory.

<details>
<summary>Hint</summary>

Requests and limits must be equal for both resources.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: ledger, namespace: ox-qos}
spec:
  containers:
    - name: c
      image: nginx:1.27-alpine
      resources:
        requests: {cpu: 100m, memory: 128Mi}
        limits: {cpu: 100m, memory: 128Mi}
EOF
```

</details>
