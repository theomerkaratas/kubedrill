# The Namespace does not exist yet

A small chart is in `/course/hz61/chart`. Install it as release `app` into Namespace `hz61-new`, which does not exist. Use a single helm command.

<details>
<summary>Hint 1</summary>

`--create-namespace`

</details>

<details>
<summary>Show solution</summary>

```bash
helm install app /course/hz61/chart -n hz61-new --create-namespace
```

Uninstalling the release later does not delete the Namespace again.

</details>
