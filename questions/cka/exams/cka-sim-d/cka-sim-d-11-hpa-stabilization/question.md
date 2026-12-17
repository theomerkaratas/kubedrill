# Autoscaler with a fast scale-down

Create an HPA `storefront` in Namespace `d-web` for the existing Deployment `storefront`:

- between `2` and `8` replicas
- target average CPU utilisation `60%`
- when load drops, it should wait only `30` seconds before scaling down

<details>
<summary>Hint</summary>

`kubectl autoscale` gets you most of the way. The window is under `spec.behavior` in `autoscaling/v2`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n d-web apply -f - <<'EOF'
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata: {name: storefront}
spec:
  scaleTargetRef: {apiVersion: apps/v1, kind: Deployment, name: storefront}
  minReplicas: 2
  maxReplicas: 8
  metrics:
    - type: Resource
      resource: {name: cpu, target: {type: Utilization, averageUtilization: 60}}
  behavior:
    scaleDown:
      stabilizationWindowSeconds: 30
EOF
```

</details>
