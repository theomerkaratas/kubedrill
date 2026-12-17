# A VPA with a floor and a ceiling

Create VerticalPodAutoscaler `orders-vpa` in Namespace `l-orders` for Deployment `orders-api`, in update mode `Recreate` (`Auto` is accepted too):

- CPU requests between `450m` and `900m`
- memory requests between `500Mi` and `2Gi`
- the policy must name the container of the Deployment explicitly

The VPA CRD is installed, but no VPA controller runs in this lab: the object is checked.

<details>
<summary>Hint</summary>

`spec.resourcePolicy.containerPolicies[]` with `containerName`, `minAllowed` and `maxAllowed`. Look up the container name in the Deployment.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: autoscaling.k8s.io/v1
kind: VerticalPodAutoscaler
metadata: {name: orders-vpa, namespace: l-orders}
spec:
  targetRef: {apiVersion: apps/v1, kind: Deployment, name: orders-api}
  updatePolicy: {updateMode: Recreate}
  resourcePolicy:
    containerPolicies:
      - containerName: nginx
        minAllowed: {cpu: 450m, memory: 500Mi}
        maxAllowed: {cpu: 900m, memory: 2Gi}
EOF
```

</details>
