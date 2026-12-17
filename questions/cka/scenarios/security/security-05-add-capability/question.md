# Grant one capability

Create a Pod `app` in Namespace `se05` (image `busybox:1.36`, command `sleep 1d`) whose container has the additional capability `NET_ADMIN`. It must not be privileged.

<details>
<summary>Hint 1</summary>

It goes into the container's `securityContext`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: se05}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: app
      image: busybox:1.36
      command: [sleep, 1d]
      securityContext:
        capabilities: {add: [NET_ADMIN]}
EOF
kubectl -n se05 wait --for=condition=Ready pod --all --timeout=180s
```

Note there is no `CAP_` prefix in Kubernetes manifests.

</details>
