# Collect the evidence

Pod `importer` in Namespace `examtasks-45` has failed. Save its logs to `/course/examtasks/45/importer.log` on the control plane.

<details>
<summary>Hint</summary>

`kubectl logs ... > file`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n examtasks-45 logs importer > /course/examtasks/45/importer.log
```

</details>
