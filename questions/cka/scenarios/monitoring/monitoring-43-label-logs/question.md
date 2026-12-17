# Logs of a whole app

Save the logs of **all** Pods labelled `app=ring` in `monitoring-43` into the single file `/course/monitoring/43/ring.txt`.

<details>
<summary>Hint</summary>

`kubectl logs -l app=ring --prefix`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n monitoring-43 logs -l app=ring --tail=-1 > /course/monitoring/43/ring.txt
```

</details>
