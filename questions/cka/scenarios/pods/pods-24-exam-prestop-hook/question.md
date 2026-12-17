# preStop hook

Create Pod `front` in Namespace `ox-stop` (image `nginx:1.27-alpine`) which runs `sleep 10` as a **preStop** hook and has a termination grace period of `45` seconds.

<details>
<summary>Hint</summary>

`lifecycle.preStop.exec`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: front, namespace: ox-stop}
spec:
  terminationGracePeriodSeconds: 45
  containers:
    - name: web
      image: nginx:1.27-alpine
      lifecycle:
        preStop:
          exec: {command: [sleep, "10"]}
EOF
```

</details>
