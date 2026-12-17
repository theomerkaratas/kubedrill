# Scale by label

Scale **all** Deployments in `workloads-44` labelled `team=blue` to `2` replicas, and leave the others alone.

<details>
<summary>Hint</summary>

`kubectl scale deploy -l ...`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n workloads-44 scale deploy -l team=blue --replicas=2
```

</details>
