# Who owns the volume?

Create a Pod `app` in Namespace `se04` (image `busybox:1.36`, command `sleep 1d`) with an emptyDir mounted at `/data`, and `fsGroup` `3000`.

<details>
<summary>Hint 1</summary>

`spec.securityContext.fsGroup`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: se04}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: app
      image: busybox:1.36
      command: [sleep, 1d]
      volumeMounts: [{name: data, mountPath: /data}]
  volumes: [{name: data, emptyDir: {}}]
  securityContext: {fsGroup: 3000}
EOF
kubectl -n se04 wait --for=condition=Ready pod --all --timeout=180s
```

`ls -ldn /data` in the Pod shows group 3000.

</details>
