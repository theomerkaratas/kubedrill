# Label and select

Label `cka-worker` with `kubedrill.io/rack=b12`. Then create Pod `probe` in Namespace `nx-zone` (image `nginx:1.27-alpine`) which can only run on nodes with that label.

<details>
<summary>Hint</summary>

`kubectl label node`, then `nodeSelector`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl label node cka-worker kubedrill.io/rack=b12 --overwrite
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: probe, namespace: nx-zone}
spec:
  nodeSelector: {kubedrill.io/rack: b12}
  containers:
    - {name: web, image: "nginx:1.27-alpine"}
EOF
```

</details>
