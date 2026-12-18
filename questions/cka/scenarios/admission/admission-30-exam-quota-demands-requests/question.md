# Deployment creates no Pods at all

Deployment `feed` in Namespace `jx-strict` creates no Pods at all. Fix the Deployment with a request of `50m` CPU per Pod. Keep the ResourceQuota as it is.

<details>
<summary>Hint</summary>

If a quota limits `requests.cpu`, every Pod must declare one.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n jx-strict set resources deploy feed --requests=cpu=50m
kubectl -n jx-strict rollout status deploy feed --timeout=180s
```

</details>
