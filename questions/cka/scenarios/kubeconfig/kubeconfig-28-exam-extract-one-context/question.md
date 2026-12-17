# Extract one context

The kubeconfig for this task is `/course/kubeconfig-28/config`. Leave your normal kubeconfig alone.

A contractor should get access to `stage` and **nothing else**. Write a self-contained kubeconfig with only that context, its cluster and its user (including the token) to `/course/kubeconfig-28/contractor`.

<details>
<summary>Hint</summary>

`view` has `--minify`, `--context` and `--raw`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl config --kubeconfig=/course/kubeconfig-28/config view --minify --raw --context=stage > /course/kubeconfig-28/contractor
```

</details>
