# Write a Pod that passes restricted

Namespace `ad04` enforces `restricted`. Create a Pod `app` in it (image `busybox:1.36`, command `sleep 1d`, user `1000`) that is admitted and runs. Do not change the Namespace.

<details>
<summary>Hint 1</summary>

Start with the four lines from the lesson.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: ad04}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: app
      image: busybox:1.36
      command: [sleep, 1d]
      securityContext:
        allowPrivilegeEscalation: false
        capabilities: {drop: [ALL]}
  securityContext:
    runAsNonRoot: true
    runAsUser: 1000
    seccompProfile: {type: RuntimeDefault}
EOF
kubectl -n ad04 wait --for=condition=Ready pod --all --timeout=180s
```

When a Pod is refused, the error message lists every field that is still missing.

</details>
