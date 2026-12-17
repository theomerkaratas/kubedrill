# A read-only filesystem

Create a Pod `app` in Namespace `se07` (image `busybox:1.36`, command `sleep 1d`) whose root filesystem is **read-only**.

<details>
<summary>Hint 1</summary>

Container-level `securityContext`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: se07}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: app
      image: busybox:1.36
      command: [sleep, 1d]
      securityContext: {readOnlyRootFilesystem: true}
EOF
kubectl -n se07 wait --for=condition=Ready pod --all --timeout=180s
```

Apps that need a temp directory get an `emptyDir` mounted on it.

</details>
