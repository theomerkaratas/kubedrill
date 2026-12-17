# Mi, Gi and m: the units

In Namespace `units`, create a Pod `cache` with image `nginx:1.27-alpine` and one container which:

1. requests a **quarter of a core** and **128 mebibytes** of memory
2. is limited to **half a core** and **256 mebibytes** of memory

Then write how many **bytes** the memory request is, as a plain number, into `/course/resources/1/bytes`.

<details>
<summary>Hint</summary>

Generate the YAML with `kubectl run cache --image=nginx:1.27-alpine -n units --dry-run=client -o yaml` and add `resources`. 1Mi is 1024 × 1024 bytes.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata:
  name: cache
  namespace: units
spec:
  containers:
    - name: cache
      image: nginx:1.27-alpine
      resources:
        requests:
          cpu: 250m
          memory: 128Mi
        limits:
          cpu: 500m
          memory: 256Mi
EOF
echo $((128 * 1024 * 1024)) > /course/resources/1/bytes
```

</details>
