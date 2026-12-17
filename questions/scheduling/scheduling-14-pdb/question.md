# Protect an app during a drain

Create a PodDisruptionBudget `web` in Namespace `sc14` which keeps at least `2` Pods with label `app=web` available.

<details>
<summary>Hint 1</summary>

`kubectl create poddisruptionbudget --help`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n sc14 create poddisruptionbudget web --selector=app=web --min-available=2
```

It does nothing against a node that crashes. It only applies to evictions.

</details>
