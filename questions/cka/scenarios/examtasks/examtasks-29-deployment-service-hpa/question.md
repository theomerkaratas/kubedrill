# Deployment, Service and autoscaler

In Namespace `team-cygnus`:

1. Create Deployment `quotes` with image `nginx:1.27-alpine`, 2 replicas, CPU request `100m` and memory request `64Mi`
2. Expose it as ClusterIP Service `quotes` on port `80`
3. Create HPA `quotes` for the Deployment: 2 to 6 replicas, target average CPU utilisation `70%`

The lab may have no metrics-server, so the HPA is checked by its spec.

<details>
<summary>Hint</summary>

`kubectl set resources`, `kubectl expose`, `kubectl autoscale`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n team-cygnus create deployment quotes --image=nginx:1.27-alpine --replicas=2
kubectl -n team-cygnus set resources deployment quotes --requests=cpu=100m,memory=64Mi
kubectl -n team-cygnus expose deployment quotes --port=80
kubectl -n team-cygnus apply -f - <<'EOF'
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata: {name: quotes}
spec:
  scaleTargetRef: {apiVersion: apps/v1, kind: Deployment, name: quotes}
  minReplicas: 2
  maxReplicas: 6
  metrics:
    - type: Resource
      resource: {name: cpu, target: {type: Utilization, averageUtilization: 70}}
EOF
kubectl -n team-cygnus rollout status deployment quotes --timeout=120s
```

</details>
