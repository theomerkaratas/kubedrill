# An HPA with scaling behavior in both directions

Create HorizontalPodAutoscaler `portal-hpa` for Deployment `portal-ui` in Namespace `j-portal`:

- average CPU utilisation `70%`
- minimum `3`, maximum `14` replicas
- scale **up** by at most `25%` of the Pods every `30` seconds
- scale **down** by at most `15%` of the Pods every `90` seconds

<details>
<summary>Hint</summary>

Search the docs for "configurable scaling behavior". `autoscaling/v2`, `spec.behavior`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata: {name: portal-hpa, namespace: j-portal}
spec:
  scaleTargetRef: {apiVersion: apps/v1, kind: Deployment, name: portal-ui}
  minReplicas: 3
  maxReplicas: 14
  metrics:
    - type: Resource
      resource:
        name: cpu
        target: {type: Utilization, averageUtilization: 70}
  behavior:
    scaleUp:
      policies: [{type: Percent, value: 25, periodSeconds: 30}]
    scaleDown:
      policies: [{type: Percent, value: 15, periodSeconds: 90}]
EOF
```

</details>
