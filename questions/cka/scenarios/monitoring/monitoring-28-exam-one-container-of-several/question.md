# One container of several

Pod `gateway` in Namespace `mx-mesh` has more than one container. Save the logs of container `proxy` to `/course/monitoring-28/proxy.log`.

<details>
<summary>Hint</summary>

`-c`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n mx-mesh logs gateway -c proxy > /course/monitoring-28/proxy.log
```

</details>
