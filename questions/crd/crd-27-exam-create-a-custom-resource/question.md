# Create a custom resource

The cluster has a custom kind `Truck` in group `lab.kubedrill.io`. Create a Truck named `t-800` in Namespace `kx-fleet` with `spec.plate` set to `34-KD-99`.

<details>
<summary>Hint</summary>

`kubectl explain truck.spec`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: lab.kubedrill.io/v1
kind: Truck
metadata: {name: t-800, namespace: kx-fleet}
spec: {plate: 34-KD-99}
EOF
```

</details>
