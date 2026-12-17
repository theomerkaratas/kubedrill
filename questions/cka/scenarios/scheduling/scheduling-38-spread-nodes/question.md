# One per zone, softly

Create Deployment `spread` in `scheduling-38` with `3` replicas of `nginx:1.27-alpine` whose Pods are spread over hostnames with a maximum skew of `1`, but are **scheduled anyway** if that is impossible.

<details>
<summary>Hint</summary>

`whenUnsatisfiable: ScheduleAnyway`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: apps/v1
kind: Deployment
metadata: {name: spread, namespace: scheduling-38}
spec:
  replicas: 3
  selector: {matchLabels: {app: spread}}
  template:
    metadata: {labels: {app: spread}}
    spec:
      topologySpreadConstraints:
        - maxSkew: 1
          topologyKey: kubernetes.io/hostname
          whenUnsatisfiable: ScheduleAnyway
          labelSelector: {matchLabels: {app: spread}}
      containers: [{name: web, image: "nginx:1.27-alpine"}]
YAML
```

</details>
