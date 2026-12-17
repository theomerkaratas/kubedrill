# Switch to production

Make `prod` the current context of `/course/kubeconfig/32/config`. Your own kubeconfig must not change.

<details>
<summary>Hint</summary>

`kubectl config use-context --kubeconfig`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl config --kubeconfig /course/kubeconfig/32/config use-context prod
```

</details>
