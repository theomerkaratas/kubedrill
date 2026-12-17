# Drain a worker for maintenance

`cka-worker` needs a kernel update. Make it unschedulable and evict all workloads from it (DaemonSet Pods stay). Do **not** make it schedulable again at the end.

<details>
<summary>Hint</summary>

`kubectl drain`, and read what it complains about.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl drain cka-worker --ignore-daemonsets --delete-emptydir-data --force --timeout=180s
```

</details>
