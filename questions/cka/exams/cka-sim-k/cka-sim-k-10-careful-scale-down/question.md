# An HPA that scales down carefully

Deployment `booking-app` runs in Namespace `k-booking`. Create HorizontalPodAutoscaler `booking-hpa` for it:

- average CPU utilisation `55%`
- minimum `1`, maximum `4` replicas
- a stabilisation window of `240` seconds for scaling down

<details>
<summary>Hint</summary>

`spec.behavior.scaleDown.stabilizationWindowSeconds`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata: {name: booking-hpa, namespace: k-booking}
spec:
  scaleTargetRef: {apiVersion: apps/v1, kind: Deployment, name: booking-app}
  minReplicas: 1
  maxReplicas: 4
  metrics:
    - type: Resource
      resource:
        name: cpu
        target: {type: Utilization, averageUtilization: 55}
  behavior:
    scaleDown:
      stabilizationWindowSeconds: 240
EOF
```

</details>
