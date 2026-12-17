# What did it say before it died?

Pod `flaky` in `monitoring-39` crashed once and is running again. Save the log of the run that **crashed** to `/course/monitoring/39/before.txt`.

<details>
<summary>Hint</summary>

`kubectl logs --previous`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n monitoring-39 logs flaky --previous > /course/monitoring/39/before.txt
```

</details>
