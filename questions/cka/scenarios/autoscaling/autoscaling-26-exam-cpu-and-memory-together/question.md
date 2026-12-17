# CPU and memory together

Create HPA `indexer` in Namespace `ux-search` for Deployment `indexer`, 2 to 9 replicas, which scales on **both** 75% average CPU utilization and 80% average memory utilization.

<details>
<summary>Hint</summary>

`metrics` is a list. `kubectl autoscale` alone is not enough.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata: {name: indexer, namespace: ux-search}
spec:
  scaleTargetRef: {apiVersion: apps/v1, kind: Deployment, name: indexer}
  minReplicas: 2
  maxReplicas: 9
  metrics:
    - {type: Resource, resource: {name: cpu, target: {type: Utilization, averageUtilization: 75}}}
    - {type: Resource, resource: {name: memory, target: {type: Utilization, averageUtilization: 80}}}
EOF
```

</details>
