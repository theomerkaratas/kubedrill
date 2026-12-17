# An app that starts slowly

Create a Pod `app` in Namespace `pd09` with image `nginx:1.27-alpine` and a startupProbe: HTTP GET `/` on port `80`, every `5` seconds, giving it up to `120` seconds to start.

<details>
<summary>Hint 1</summary>

120 seconds at 5 seconds per try is how many tries?

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: pd09}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: app
      image: nginx:1.27-alpine
      startupProbe:
        httpGet: {path: /, port: 80}
        periodSeconds: 5
        failureThreshold: 24
EOF
kubectl -n pd09 wait --for=condition=Ready pod --all --timeout=180s
```

24 tries of 5 seconds.

</details>
