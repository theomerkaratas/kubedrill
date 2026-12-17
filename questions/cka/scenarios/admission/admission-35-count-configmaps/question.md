# At most three Secrets

Allow at most `3` Secrets in Namespace `admission-35`, with ResourceQuota `secret-cap`.

<details>
<summary>Hint</summary>

`--hard=count/secrets=3`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n admission-35 create quota secret-cap --hard=count/secrets=3
```

</details>
