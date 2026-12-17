# Nobody is home

Service `api` in `troubleshoot-47` answers nothing, although nothing is crashing and no events look wrong. Make it work with `2` Pods.

<details>
<summary>Hint</summary>

`kubectl get deploy`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n troubleshoot-47 scale deploy api --replicas=2
kubectl -n troubleshoot-47 rollout status deploy api --timeout=180s
```

</details>
