# It refuses to start

Pod `app` in Namespace `se09` is stuck in `CreateContainerConfigError`. Make it run, **keeping `runAsNonRoot: true`**. Use UID `1000`. You will need to recreate the Pod.

<details>
<summary>Hint 1</summary>

`kubectl -n se09 get pod app -o yaml > app.yaml`, edit, then `kubectl replace --force -f app.yaml`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n se09 delete pod app
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: se09}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: app
      image: busybox:1.36
      command: [sleep, 1d]
  securityContext: {runAsNonRoot: true, runAsUser: 1000}
EOF
kubectl -n se09 wait --for=condition=Ready pod --all --timeout=180s
```

The event said: container has runAsNonRoot and image will run as root.

</details>
