# List the CRDs of an operator

An operator installed several CRDs in the API group `lab.kubedrill.io`. Write their full names (`plural.group`) to `/course/crd-28/crds`, one per line.

<details>
<summary>Hint</summary>

`kubectl get crd`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl get crd -o name | grep lab.kubedrill.io | cut -d/ -f2 > /course/crd-28/crds
```

</details>
