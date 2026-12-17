# Next to the cache

Pod `cache` (label `app=cache`) runs in Namespace `sx-fast`. Create Pod `api` (image `nginx:1.27-alpine`) in the same Namespace which is **required** to run on the same node as `cache`.

<details>
<summary>Hint</summary>

`podAffinity` with `topologyKey: kubernetes.io/hostname`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: api, namespace: sx-fast}
spec:
  affinity:
    podAffinity:
      requiredDuringSchedulingIgnoredDuringExecution:
        - topologyKey: kubernetes.io/hostname
          labelSelector:
            matchLabels: {app: cache}
  containers:
    - {name: api, image: "nginx:1.27-alpine"}
EOF
```

</details>
