# Leave a note on the node

Annotate `cka-worker` with `kubedrill.io/rack-34=b12`.

<details>
<summary>Hint</summary>

`kubectl annotate node`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl annotate node cka-worker kubedrill.io/rack-34=b12 --overwrite
```

</details>
