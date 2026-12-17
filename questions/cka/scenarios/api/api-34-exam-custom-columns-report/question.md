# Custom columns report

Write a table of the Deployments in Namespace `px-inv` to `/course/api-34/report`, with exactly the columns `NAME` and `IMAGE` (image of the first container), sorted by name.

<details>
<summary>Hint</summary>

`-o custom-columns` and `--sort-by`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n px-inv get deploy --sort-by=.metadata.name -o custom-columns=NAME:.metadata.name,IMAGE:.spec.template.spec.containers[0].image > /course/api-34/report
```

</details>
