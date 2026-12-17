# Default Namespace of a context

The kubeconfig for this task is `/course/kubeconfig-22/config`. Leave your normal kubeconfig alone.

Context `prod` should use Namespace `payments` by default.

<details>
<summary>Hint</summary>

`set-context`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl config --kubeconfig=/course/kubeconfig-22/config set-context prod --namespace=payments
```

</details>
