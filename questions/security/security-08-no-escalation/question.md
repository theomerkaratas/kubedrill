# No way up

Create a Pod `app` in Namespace `se08` (image `busybox:1.36`, command `sleep 1d`) whose container **does not allow privilege escalation**.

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
metadata: {name: app, namespace: se08}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: app
      image: busybox:1.36
      command: [sleep, 1d]
      securityContext: {allowPrivilegeEscalation: false}
EOF
kubectl -n se08 wait --for=condition=Ready pod --all --timeout=180s
```

This is one of the fields the `restricted` Pod Security level requires.

</details>
