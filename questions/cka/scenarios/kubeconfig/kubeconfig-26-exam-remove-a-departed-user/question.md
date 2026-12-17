# Remove a departed user

The kubeconfig for this task is `/course/kubeconfig-26/config`. Leave your normal kubeconfig alone.

User `ada` has left the company. Remove the user entry and every context that uses it.

<details>
<summary>Hint</summary>

`unset` or `delete-user`, and `delete-context`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl config --kubeconfig=/course/kubeconfig-26/config delete-user ada
kubectl config --kubeconfig=/course/kubeconfig-26/config delete-context dev
```

</details>
