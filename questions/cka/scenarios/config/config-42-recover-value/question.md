# What is the password?

Write the decoded value of key `api-token` from Secret `partner` in `config-42` to `/course/config/42/token.txt`. The key contains a dash.

<details>
<summary>Hint</summary>

`-o jsonpath='{.data.api-token}' | base64 -d`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n config-42 get secret partner -o jsonpath='{.data.api-token}' | base64 -d > /course/config/42/token.txt
```

</details>
