# HPA for a checkout service

Create a HorizontalPodAutoscaler `checkout` in Namespace `ux-shop` for Deployment `checkout`: between `2` and `7` replicas, target `65`% average CPU utilization.

<details>
<summary>Hint</summary>

`kubectl autoscale`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata: {name: checkout, namespace: ux-shop}
spec:
  scaleTargetRef: {apiVersion: apps/v1, kind: Deployment, name: checkout}
  minReplicas: 2
  maxReplicas: 7
  metrics:
    - {type: Resource, resource: {name: cpu, target: {type: Utilization, averageUtilization: 65}}}
EOF
```

</details>
