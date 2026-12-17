# A VPA that never evicts

Create VerticalPodAutoscaler `store-vpa` for StatefulSet `store-cache` in Namespace `j-caching`. It should set CPU and memory requests for **newly created** Pods, but must never evict the existing ones.

The VPA CRD is installed, but no VPA controller runs in this lab: the object is checked.

<details>
<summary>Hint</summary>

Look at the update modes: `Off`, `Initial`, `Recreate`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: autoscaling.k8s.io/v1
kind: VerticalPodAutoscaler
metadata: {name: store-vpa, namespace: j-caching}
spec:
  targetRef: {apiVersion: apps/v1, kind: StatefulSet, name: store-cache}
  updatePolicy: {updateMode: Initial}
EOF
```

</details>
