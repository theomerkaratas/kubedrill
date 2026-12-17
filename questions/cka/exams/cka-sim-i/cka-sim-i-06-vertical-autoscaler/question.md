# A VerticalPodAutoscaler

Create VerticalPodAutoscaler `reporting-vpa` in Namespace `i-reporting` for Deployment `reporting-engine`. It should adjust the CPU and memory requests of the Pods automatically, in update mode `Recreate` (its deprecated alias `Auto` is accepted too).

The VPA CRD is installed, but no VPA controller runs in this lab: the object is checked.

<details>
<summary>Hint</summary>

`apiVersion: autoscaling.k8s.io/v1`, with `spec.targetRef` and `spec.updatePolicy.updateMode`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: autoscaling.k8s.io/v1
kind: VerticalPodAutoscaler
metadata: {name: reporting-vpa, namespace: i-reporting}
spec:
  targetRef: {apiVersion: apps/v1, kind: Deployment, name: reporting-engine}
  updatePolicy: {updateMode: Recreate}
EOF
```

</details>
