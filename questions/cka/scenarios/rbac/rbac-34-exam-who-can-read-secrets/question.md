# Who can read Secrets

Namespace `rx-sec` has the ServiceAccounts `web`, `backup` and `metrics`. Exactly one of them can `list` Secrets in that Namespace. Write its name to `/course/rbac-34/answer`.

<details>
<summary>Hint</summary>

`kubectl auth can-i list secrets --as=system:serviceaccount:...`

</details>

<details>
<summary>Show solution</summary>

```bash
for s in web backup metrics; do kubectl auth can-i list secrets -n rx-sec --as=system:serviceaccount:rx-sec:$s >/dev/null && echo $s > /course/rbac-34/answer; done; true
```

</details>
