# Scale on one container only

Create HPA `catalog` in Namespace `ux-mesh` for Deployment `catalog` (max 5 replicas). Only the CPU utilization of its container **`web`** may count, at a target of `60`%, so that sidecars added later don't influence it.

<details>
<summary>Hint</summary>

Metric type `ContainerResource`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata: {name: catalog, namespace: ux-mesh}
spec:
  scaleTargetRef: {apiVersion: apps/v1, kind: Deployment, name: catalog}
  maxReplicas: 5
  metrics:
    - {type: ContainerResource, containerResource: {name: cpu, container: web, target: {type: Utilization, averageUtilization: 60}}}
EOF
```

</details>
