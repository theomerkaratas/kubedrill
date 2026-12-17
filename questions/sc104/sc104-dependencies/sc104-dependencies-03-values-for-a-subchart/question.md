# Set a subchart value from the parent

`/course/sc104/dependencies/3/hello` depends on `cache`. Without editing `cache` or anything in `charts/`, change the parent so that by default the cache ConfigMap has the message `warm` and the cache Deployment has `2` replicas.

The parent's own message must stay `hello`.

<details>
<summary>Hint</summary>

Only the parent's `values.yaml` needs to change.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/sc104/dependencies/3/hello
printf 'cache:\n  message: warm\n  replicas: 2\n' >> values.yaml
```

</details>
