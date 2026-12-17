# An HPA with two scale-down policies

Create HorizontalPodAutoscaler `quote-hpa` for Deployment `quote-api` in Namespace `l-quote`:

- minimum `3`, maximum `18` replicas
- average CPU utilisation `60%`
- when scaling down, remove at most `4` Pods **or** `25%` of the current replicas within `60` seconds, **whichever removes fewer Pods**

<details>
<summary>Hint</summary>

Two entries in `behavior.scaleDown.policies`, plus `selectPolicy`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata: {name: quote-hpa, namespace: l-quote}
spec:
  scaleTargetRef: {apiVersion: apps/v1, kind: Deployment, name: quote-api}
  minReplicas: 3
  maxReplicas: 18
  metrics:
    - type: Resource
      resource:
        name: cpu
        target: {type: Utilization, averageUtilization: 60}
  behavior:
    scaleDown:
      selectPolicy: Min
      policies:
        - {type: Pods, value: 4, periodSeconds: 60}
        - {type: Percent, value: 25, periodSeconds: 60}
EOF
```

</details>
