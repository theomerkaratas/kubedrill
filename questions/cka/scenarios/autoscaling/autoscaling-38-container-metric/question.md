# Ignore the sidecar

Create HPA `front` in `autoscaling-38` for Deployment `front` (1 to 5 replicas) which scales on the CPU utilisation of container `nginx` **only**, target `65%`.

<details>
<summary>Hint</summary>

`type: ContainerResource` with `containerResource.container`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata: {name: front, namespace: autoscaling-38}
spec:
  scaleTargetRef: {apiVersion: apps/v1, kind: Deployment, name: front}
  maxReplicas: 5
  metrics:
    - type: ContainerResource
      containerResource:
        name: cpu
        container: nginx
        target: {type: Utilization, averageUtilization: 65}
YAML
```

</details>
