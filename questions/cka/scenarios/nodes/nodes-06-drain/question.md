# Empty a node for maintenance

Node `cka-worker` gets a kernel update today. Drain it. It is fine to lose Pods that have no controller.

<details>
<summary>Hint 1</summary>

kubectl tells you which flag is missing, one at a time.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl drain cka-worker --ignore-daemonsets --delete-emptydir-data --force --timeout=180s
```

After the maintenance, `kubectl uncordon cka-worker` lets Pods back on.

</details>
