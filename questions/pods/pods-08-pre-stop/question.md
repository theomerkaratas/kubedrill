# Say goodbye properly

Create a Pod `app` in Namespace `pd08` (image `busybox:1.36`, command `sleep 1d`) with a `preStop` hook running `sleep 5` and a termination grace period of `45` seconds.

<details>
<summary>Hint 1</summary>

The grace period is on the Pod, the hook on the container.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: pd08}
spec:
  terminationGracePeriodSeconds: 45
  containers:
    - name: app
      image: busybox:1.36
      command: [sleep, 1d]
      lifecycle:
        preStop:
          exec: {command: [sleep, "5"]}
EOF
```

A short preStop sleep is a common trick to let load balancers stop sending traffic first.

</details>
