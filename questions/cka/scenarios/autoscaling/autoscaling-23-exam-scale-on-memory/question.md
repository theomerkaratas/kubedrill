# Scale on memory

Create HPA `sessions` in Namespace `ux-cache` for Deployment `sessions`: 1 to 4 replicas, scaling on an **average memory usage of `200Mi` per Pod** (an absolute value, not a percentage).

<details>
<summary>Hint</summary>

Target type `AverageValue`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata: {name: sessions, namespace: ux-cache}
spec:
  scaleTargetRef: {apiVersion: apps/v1, kind: Deployment, name: sessions}
  maxReplicas: 4
  metrics:
    - {type: Resource, resource: {name: memory, target: {type: AverageValue, averageValue: 200Mi}}}
EOF
```

</details>
