# Remove a former colleague

User `kerem` has left the company. Remove their credentials from `/course/kubeconfig/36/config`. Keep the other user.

<details>
<summary>Hint</summary>

`kubectl config delete-user`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl config --kubeconfig /course/kubeconfig/36/config delete-user kerem
```

</details>
