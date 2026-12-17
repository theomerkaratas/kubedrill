# What does this group add?

Write the names of all CRDs belonging to the group `c38.kubedrill.io` to `/course/crd/38/crds.txt`, one per line.

<details>
<summary>Hint</summary>

`kubectl get crd -o name | grep`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl get crd -o name | grep 'c38.kubedrill.io' | cut -d/ -f2 > /course/crd/38/crds.txt
```

</details>
