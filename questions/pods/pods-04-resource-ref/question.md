# Tell the app its own limit

Create a Pod `app` in Namespace `pd04` (image `busybox:1.36`, command `sleep 1d`) with a memory limit of `128Mi` and an environment variable `MEM_MB` that contains that limit **in Mi** (so `128`), taken from the limit itself.

<details>
<summary>Hint 1</summary>

You need `divisor: 1Mi`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: pd04}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: app
      image: busybox:1.36
      command: [sleep, 1d]
      resources:
        limits: {memory: 128Mi}
      env:
        - name: MEM_MB
          valueFrom:
            resourceFieldRef: {resource: limits.memory, divisor: 1Mi}
EOF
kubectl -n pd04 wait --for=condition=Ready pod --all --timeout=180s
```

JVM heap sizes are a common use for this.

</details>
