# Autoscale on memory

Create HPA `payments-hpa` for Deployment `payments-worker` in Namespace `g-backend`. An incomplete template is at `/course/sim-g/8/hpa.yaml`.

- between `2` and `10` replicas
- keep the average **memory utilisation** of the Pods at `70%`

metrics-server may not be installed, so current usage can show as `<unknown>`. Only the configuration is checked.

<details>
<summary>Hint</summary>

`autoscaling/v2`, a metric of `type: Resource` with `name: memory` and target type `Utilization`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata: {name: payments-hpa, namespace: g-backend}
spec:
  scaleTargetRef: {apiVersion: apps/v1, kind: Deployment, name: payments-worker}
  minReplicas: 2
  maxReplicas: 10
  metrics:
    - type: Resource
      resource: {name: memory, target: {type: Utilization, averageUtilization: 70}}
EOF
```

</details>
