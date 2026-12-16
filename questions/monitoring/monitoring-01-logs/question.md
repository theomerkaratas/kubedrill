# Find the error in the logs

Pod `payments` in Namespace `mo01` logs a lot, and one line contains `ERROR`. Save **that line** to `/course/mo01/error.txt`.

<details>
<summary>Hint 1</summary>

Pipe the logs into `grep`.

</details>

<details>
<summary>Hint 2</summary>

`kubectl -n mo01 logs payments | grep ERROR > /course/mo01/error.txt`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n mo01 logs payments | grep ERROR > /course/mo01/error.txt
```

Filtering first and reading second saves a lot of time in the exam.

</details>
