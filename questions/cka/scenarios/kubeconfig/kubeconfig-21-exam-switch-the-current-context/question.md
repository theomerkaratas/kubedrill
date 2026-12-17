# Switch the current context

The kubeconfig for this task is `/course/kubeconfig-21/config`. Leave your normal kubeconfig alone.

Make `prod` the current context of that file.

<details>
<summary>Hint</summary>

`kubectl config --kubeconfig=... use-context`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl config --kubeconfig=/course/kubeconfig-21/config use-context prod
```

</details>
