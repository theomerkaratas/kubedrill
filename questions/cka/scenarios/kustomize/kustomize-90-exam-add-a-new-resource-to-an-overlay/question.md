# Add a new resource to an overlay

There is a Kustomize project at `/course/kustomize-90` with a `base` and an `overlay` for Namespace `kx-hpa`. Add a HorizontalPodAutoscaler `web` to the **overlay only**: Deployment `web`, 2 to 6 replicas, 65% average CPU. Apply it.

<details>
<summary>Hint</summary>

Write the manifest into the overlay directory and list it under `resources`.

</details>

<details>
<summary>Show solution</summary>

```bash
cat > /course/kustomize-90/overlay/hpa.yaml <<'EOF'
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata:
  name: web
spec:
  scaleTargetRef: {apiVersion: apps/v1, kind: Deployment, name: web}
  minReplicas: 2
  maxReplicas: 6
  metrics:
    - type: Resource
      resource:
        name: cpu
        target: {type: Utilization, averageUtilization: 65}
EOF
sed -i 's|  - ../base|  - ../base\n  - hpa.yaml|' /course/kustomize-90/overlay/kustomization.yaml
kubectl apply -k /course/kustomize-90/overlay
```

</details>
