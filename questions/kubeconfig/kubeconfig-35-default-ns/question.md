# Stop typing -n

Make context `work` in `/course/kubeconfig/35/config` use Namespace `payments` by default.

<details>
<summary>Hint</summary>

`kubectl config set-context work --namespace=...`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl config --kubeconfig /course/kubeconfig/35/config set-context work --namespace=payments
```

</details>
