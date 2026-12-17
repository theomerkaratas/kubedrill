# Add a context

The kubeconfig for this task is `/course/kubeconfig-25/config`. Leave your normal kubeconfig alone.

Add a context `dr` which talks to cluster `ankara` as user `ada`, with Namespace `failover`. Don't make it the current context.

<details>
<summary>Hint</summary>

`set-context` creates a context that doesn't exist.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl config --kubeconfig=/course/kubeconfig-25/config set-context dr --cluster=ankara --user=ada --namespace=failover
```

</details>
