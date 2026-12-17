# Scale on memory

Create an HPA `web` in Namespace `au05` for Deployment `web`: between `1` and `5` replicas, targeting an average **memory** utilization of `70`%.

<details>
<summary>Hint 1</summary>

Copy the shape from the HPA walkthrough in the docs.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata: {name: web, namespace: au05}
spec:
  scaleTargetRef: {apiVersion: apps/v1, kind: Deployment, name: web}
  minReplicas: 1
  maxReplicas: 5
  metrics:
    - type: Resource
      resource:
        name: memory
        target: {type: Utilization, averageUtilization: 70}
EOF
```

Utilization is a percentage **of the request**, so the Pods need a memory request for this to work.

</details>
