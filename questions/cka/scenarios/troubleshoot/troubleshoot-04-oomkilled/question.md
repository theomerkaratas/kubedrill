# Killed on startup

Deployment `renderer` in Namespace `ts-reports` keeps restarting. It loads a large dataset into memory when it starts.

1. Confirm why the container is being terminated
2. Fix it by setting the memory limit to `512Mi`. Do not change the command

<details>
<summary>Hint 1</summary>

Look for `Last State` in `kubectl -n ts-reports describe pod`.

</details>

<details>
<summary>Hint 2</summary>

`kubectl set resources deployment renderer --limits=memory=512Mi`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ts-reports describe pods | grep -A5 'Last State' || true

kubectl -n ts-reports set resources deployment/renderer --limits=memory=512Mi
kubectl -n ts-reports rollout status deployment/renderer --timeout=150s
```

Going over a memory limit gets the container killed. Going over a CPU limit only throttles it.

</details>
