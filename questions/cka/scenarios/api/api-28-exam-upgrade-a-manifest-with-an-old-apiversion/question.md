# Upgrade a manifest with an old apiVersion

`/course/api-28/hpa.yaml` was written years ago and no longer applies. Update it to a served API version, keeping its meaning (70% average CPU), and apply it.

<details>
<summary>Hint</summary>

In `autoscaling/v2` the CPU target moved into `metrics`.

</details>

<details>
<summary>Show solution</summary>

```bash
cat > /course/api-28/hpa.yaml <<'EOF'
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata:
  name: web
  namespace: px-scale
spec:
  scaleTargetRef: {apiVersion: apps/v1, kind: Deployment, name: web}
  minReplicas: 2
  maxReplicas: 5
  metrics:
    - type: Resource
      resource:
        name: cpu
        target: {type: Utilization, averageUtilization: 70}
EOF
kubectl apply -f /course/api-28/hpa.yaml
```

</details>
