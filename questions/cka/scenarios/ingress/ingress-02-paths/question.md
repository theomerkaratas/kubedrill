# Two paths, two Services

Create an Ingress `app` in Namespace `ig02` for host `app.example.com`:

- everything under `/api` goes to Service `api` port `8080`, as a **Prefix** match
- only exactly `/health` goes to Service `status` port `80`

<details>
<summary>Hint 1</summary>

With `kubectl create ingress`, a trailing `*` makes a rule Prefix, and no `*` makes it Exact.

</details>

<details>
<summary>Hint 2</summary>

You can pass `--rule` twice.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ig02 create ingress app --rule='app.example.com/api*=api:8080' --rule='app.example.com/health=status:80'
```

kubectl groups both rules under the same host.

</details>
