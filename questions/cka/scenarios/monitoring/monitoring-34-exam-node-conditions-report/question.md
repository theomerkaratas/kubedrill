# Node conditions report

Write the status of the conditions `Ready`, `MemoryPressure` and `DiskPressure` of node `cka-worker` to `/course/monitoring-34/conditions`, one per line as `Type=Status`, for example `Ready=True`.

<details>
<summary>Hint</summary>

`kubectl describe node`, or jsonpath over `.status.conditions`.

</details>

<details>
<summary>Show solution</summary>

```bash
for c in Ready MemoryPressure DiskPressure; do echo "$c=$(kubectl get node cka-worker -o jsonpath="{.status.conditions[?(@.type=='$c')].status}")"; done > /course/monitoring-34/conditions
```

</details>
