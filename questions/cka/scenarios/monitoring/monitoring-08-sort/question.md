# Sort to find the oldest

The ConfigMaps in Namespace `mo08` were created a few seconds apart. Using `--sort-by`, find the one that was created **last** and write its name into `/course/mo08/newest.txt`.

(`kube-root-ca.crt` is created by Kubernetes and doesn't count.)

<details>
<summary>Hint 1</summary>

The field is `.metadata.creationTimestamp`.

</details>

<details>
<summary>Hint 2</summary>

`kubectl -n mo08 get configmaps --sort-by=.metadata.creationTimestamp`, the newest is at the bottom.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n mo08 get configmaps --sort-by=.metadata.creationTimestamp
echo bravo > /course/mo08/newest.txt
```

Sorting is ascending, so the newest object is the last line.

</details>
