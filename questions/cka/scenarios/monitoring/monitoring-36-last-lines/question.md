# The last five lines

Save the **last 5 lines** of the log of Pod `counter` in `monitoring-36` to `/course/monitoring/36/tail.txt`.

<details>
<summary>Hint</summary>

`kubectl logs --tail`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n monitoring-36 logs counter --tail=5 > /course/monitoring/36/tail.txt
```

</details>
