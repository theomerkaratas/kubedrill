# Find out what an operator added

A certificate operator has been installed in the cluster. All of its resources are in the API group `pki.kubedrill.io`.

1. Write the names of its CRDs, one per line, into `/course/sim-d/9/crds`
2. Write the documentation of the field `spec.renewBefore` of the `Certificate` kind into `/course/sim-d/9/renew-before`

<details>
<summary>Hint</summary>

`kubectl get crd`, `kubectl explain`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl get crd -o name | grep pki.kubedrill.io | cut -d/ -f2 > /course/sim-d/9/crds
for i in $(seq 20); do
  kubectl explain certificates.pki.kubedrill.io.spec.renewBefore > /course/sim-d/9/renew-before 2>/dev/null && break
  sleep 3
done
```

</details>
