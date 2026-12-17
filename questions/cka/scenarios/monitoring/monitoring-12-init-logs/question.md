# What did the init container say?

Pod `app` in Namespace `mo12` has an init container `prepare`, which printed a migration id. Save its logs to `/course/mo12/init.txt`.

<details>
<summary>Hint 1</summary>

`kubectl -n mo12 logs app -c prepare`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n mo12 logs app -c prepare > /course/mo12/init.txt
```

If a Pod hangs in `Init:0/1`, this is the log to read.

</details>
