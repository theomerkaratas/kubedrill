# An alias for something outside

Apps in Namespace `sv06` should reach the company database under the short name `db`. The real host is `db.prod.example.com`. Create the Service for that.

<details>
<summary>Hint 1</summary>

`kubectl create service externalname --help`

</details>

<details>
<summary>Hint 2</summary>

`--external-name`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n sv06 create service externalname db --external-name=db.prod.example.com
```

Nothing checks that the target exists. It is pure DNS.

</details>
