# Prefer the worker

Create Deployment `soft` in `scheduling-36` (image `nginx:1.27-alpine`) which **prefers** nodes labelled `kubernetes.io/hostname=cka-worker` with weight `80`, but may run elsewhere.

<details>
<summary>Hint</summary>

`preferredDuringSchedulingIgnoredDuringExecution` takes `weight` and `preference`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: apps/v1
kind: Deployment
metadata: {name: soft, namespace: scheduling-36}
spec:
  selector: {matchLabels: {app: soft}}
  template:
    metadata: {labels: {app: soft}}
    spec:
      affinity:
        nodeAffinity:
          preferredDuringSchedulingIgnoredDuringExecution:
            - weight: 80
              preference:
                matchExpressions: [{key: kubernetes.io/hostname, operator: In, values: [cka-worker]}]
      containers: [{name: web, image: "nginx:1.27-alpine"}]
YAML
```

</details>
