# Label a node

Label node `cka-worker` with `kubedrill.io/disk=fast`. Then create a Pod `app` in Namespace `nd09` (image `busybox:1.36`, command `sleep 1d`) that can **only** run on nodes with that label.

<details>
<summary>Hint 1</summary>

A `nodeSelector` is enough.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl label node cka-worker kubedrill.io/disk=fast
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: nd09}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: app
      image: busybox:1.36
      command: [sleep, 1d]
  nodeSelector: {kubedrill.io/disk: fast}
EOF
kubectl -n nd09 wait --for=condition=Ready pod --all --timeout=180s
```

The lab removes `kubedrill.io/` labels again when you open the next scenario.

</details>
