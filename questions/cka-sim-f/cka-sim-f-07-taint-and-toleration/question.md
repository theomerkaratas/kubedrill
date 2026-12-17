# Keep one Pod off a node and let another on

1. Taint node `cka-worker` with key `kubedrill.io/tier`, value `critical`, effect `NoSchedule`
2. In Namespace `f-cache`, create Pod `dev-cache` with image `redis:7-alpine` and no toleration. It must **not** be scheduled on `cka-worker` (it is fine if it stays `Pending`)
3. In the same Namespace, create Pod `prod-cache` with image `redis:7-alpine` and a toleration for that taint (operator `Equal`), so that it runs on `cka-worker`

<details>
<summary>Hint</summary>

A toleration only allows a Pod onto the node. To make sure it lands there, add a `nodeSelector` for `kubernetes.io/hostname`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl taint node cka-worker kubedrill.io/tier=critical:NoSchedule
kubectl -n f-cache run dev-cache --image=redis:7-alpine
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: prod-cache, namespace: f-cache}
spec:
  nodeSelector: {kubernetes.io/hostname: cka-worker}
  tolerations:
    - {key: kubedrill.io/tier, operator: Equal, value: critical, effect: NoSchedule}
  containers:
    - name: cache
      image: redis:7-alpine
EOF
kubectl -n f-cache wait --for=condition=Ready pod/prod-cache --timeout=180s
```

</details>
