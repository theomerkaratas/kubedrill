# Protect during a drain

Deployment `api` in `scheduling-41` has `3` replicas. Create PodDisruptionBudget `api-pdb` so that voluntary disruptions always leave at least `2` of them running.

<details>
<summary>Hint</summary>

`kubectl create pdb --help`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n scheduling-41 create pdb api-pdb --selector=app=api --min-available=2
```

</details>
