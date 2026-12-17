# Next to the cache

Pod `cache` (label `app=cache`) runs in `scheduling-43`. Create Pod `worker` (image `nginx:1.27-alpine`) which **must** run on the same node as the cache.

<details>
<summary>Hint</summary>

`podAffinity` with `topologyKey: kubernetes.io/hostname`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: v1
kind: Pod
metadata: {name: worker, namespace: scheduling-43}
spec:
  affinity:
    podAffinity:
      requiredDuringSchedulingIgnoredDuringExecution:
        - topologyKey: kubernetes.io/hostname
          labelSelector: {matchLabels: {app: cache}}
  containers: [{name: web, image: "nginx:1.27-alpine"}]
YAML
kubectl -n scheduling-43 wait --for=condition=Ready pod/worker --timeout=180s
```

</details>
