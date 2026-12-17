# Scale on absolute CPU

Create HPA `api` in `autoscaling-33` for Deployment `api` (1 to 5 replicas) which targets an average CPU **usage of `250m` per Pod**, not a percentage.

<details>
<summary>Hint</summary>

`target.type: AverageValue`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata: {name: api, namespace: autoscaling-33}
spec:
  scaleTargetRef: {apiVersion: apps/v1, kind: Deployment, name: api}
  maxReplicas: 5
  metrics:
    - type: Resource
      resource:
        name: cpu
        target: {type: AverageValue, averageValue: 250m}
YAML
```

</details>
