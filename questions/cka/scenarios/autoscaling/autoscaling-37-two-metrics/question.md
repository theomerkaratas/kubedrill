# CPU and memory

Create HPA `mix` in `autoscaling-37` for Deployment `mix` (2 to 10 replicas) which scales on **both** CPU at `60%` and memory at `80%` utilisation.

<details>
<summary>Hint</summary>

`metrics` is a list.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata: {name: mix, namespace: autoscaling-37}
spec:
  scaleTargetRef: {apiVersion: apps/v1, kind: Deployment, name: mix}
  minReplicas: 2
  maxReplicas: 10
  metrics:
    - {type: Resource, resource: {name: cpu, target: {type: Utilization, averageUtilization: 60}}}
    - {type: Resource, resource: {name: memory, target: {type: Utilization, averageUtilization: 80}}}
YAML
```

</details>
