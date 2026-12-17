# Take everything away

Create a Pod `app` in Namespace `se06` (image `busybox:1.36`, command `sleep 1d`) whose container has **all capabilities dropped**.

<details>
<summary>Hint 1</summary>

`capabilities.drop`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: se06}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: app
      image: busybox:1.36
      command: [sleep, 1d]
      securityContext:
        capabilities: {drop: [ALL]}
EOF
kubectl -n se06 wait --for=condition=Ready pod --all --timeout=180s
```

`grep CapEff /proc/1/status` in the container now shows only zeros.

</details>
