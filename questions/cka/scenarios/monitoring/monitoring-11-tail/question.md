# Only the end of the log

Pod `app` in Namespace `mo11` printed 500 lines. Save **only the last 5** to `/course/mo11/tail.txt`.

<details>
<summary>Hint 1</summary>

`--tail`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n mo11 logs app --tail=5 > /course/mo11/tail.txt
```

On a Pod that has been running for a week, `--tail` is the difference between one second and several minutes.

</details>
