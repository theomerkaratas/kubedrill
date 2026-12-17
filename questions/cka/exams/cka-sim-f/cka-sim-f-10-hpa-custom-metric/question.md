# Autoscale on a custom metric

Create HPA `orders-hpa` for Deployment `orders-api` in Namespace `f-api`. A half-finished manifest is at `/course/sim-f/10/hpa.yaml`.

- between `2` and `12` replicas
- scale on the Pods metric `http_requests_per_second`, with a target average value of `750` per Pod

No metrics adapter is installed, so the HPA will report that it cannot read the metric. That is expected.

<details>
<summary>Hint</summary>

`type: Pods`, with `pods.metric.name` and `pods.target` of type `AverageValue`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata: {name: orders-hpa, namespace: f-api}
spec:
  scaleTargetRef: {apiVersion: apps/v1, kind: Deployment, name: orders-api}
  minReplicas: 2
  maxReplicas: 12
  metrics:
    - type: Pods
      pods:
        metric: {name: http_requests_per_second}
        target: {type: AverageValue, averageValue: "750"}
EOF
```

</details>
