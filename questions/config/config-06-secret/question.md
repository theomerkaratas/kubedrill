# Create a Secret and read it back

1. Secret `legacy` exists in Namespace `cf06`. Decode the value of its key `token` and write it into `/course/cf06/token.txt`
2. Create a new Secret `db` in `cf06` with `password=s3cr3t`

<details>
<summary>Hint 1</summary>

`kubectl -n cf06 get secret legacy -o jsonpath='{.data.token}' | base64 -d`

</details>

<details>
<summary>Hint 2</summary>

`kubectl create secret generic --help`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n cf06 get secret legacy -o jsonpath='{.data.token}' | base64 -d > /course/cf06/token.txt
kubectl -n cf06 create secret generic db --from-literal=password=s3cr3t
```

This is why access to Secrets is controlled with RBAC, and why they should not be committed to Git.

</details>
