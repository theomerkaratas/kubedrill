# Atomic upgrade

Release `api-docs` in Namespace `hx-safe` should get `message=v2`. Upgrade it (chart at `/course/helm-92/chart`) so that the command waits for the resources and **automatically rolls back** if the upgrade fails. Write the flag that does the automatic rollback into `/course/helm-92/flag`.

<details>
<summary>Hint</summary>

`helm upgrade --help | grep -i roll`

</details>

<details>
<summary>Show solution</summary>

```bash
helm upgrade api-docs /course/helm-92/chart -n hx-safe --atomic --timeout 180s --set message=v2
echo --atomic > /course/helm-92/flag
```

</details>
