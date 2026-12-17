# Only the errors

Save all lines of the log of Pod `svc` in `monitoring-37` that contain `ERROR` to `/course/monitoring/37/errors.txt`.

<details>
<summary>Hint</summary>

`| grep ERROR`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n monitoring-37 logs svc | grep ERROR > /course/monitoring/37/errors.txt
```

</details>
