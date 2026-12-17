# Validate without creating

Before the change window, check whether the API server would accept `/course/api-32/a.yaml` and `/course/api-32/b.yaml`. One of them is invalid. Write the file name of the invalid one (`a.yaml` or `b.yaml`) to `/course/api-32/invalid`. **Nothing may be created.**

<details>
<summary>Hint</summary>

`--dry-run=server`

</details>

<details>
<summary>Show solution</summary>

```bash
for f in a.yaml b.yaml; do kubectl apply --dry-run=server -f /course/api-32/$f >/dev/null 2>&1 || echo $f > /course/api-32/invalid; done
```

</details>
