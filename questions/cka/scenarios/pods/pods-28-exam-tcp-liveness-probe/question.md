# TCP liveness probe

Create Pod `broker` in Namespace `ox-live` (image `nginx:1.27-alpine`) with a liveness probe that checks whether **TCP port 80 accepts connections**, every `7` seconds, first after `15` seconds.

<details>
<summary>Hint</summary>

`tcpSocket`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: broker, namespace: ox-live}
spec:
  containers:
    - name: c
      image: nginx:1.27-alpine
      livenessProbe:
        tcpSocket: {port: 80}
        initialDelaySeconds: 15
        periodSeconds: 7
EOF
```

</details>
