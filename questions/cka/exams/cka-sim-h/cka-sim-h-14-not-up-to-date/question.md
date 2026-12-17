# A Deployment that is not up to date

`kubectl -n h-slate get deployments` shows `0` in the `UP-TO-DATE` column for Deployment `slate-api`. Troubleshoot it and make sure the Deployment is up to date.

<details>
<summary>Hint</summary>

What would stop a Deployment from acting on a change to its template? Read `kubectl describe`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n h-slate rollout resume deployment slate-api
kubectl -n h-slate rollout status deployment slate-api --timeout=180s
```

</details>
