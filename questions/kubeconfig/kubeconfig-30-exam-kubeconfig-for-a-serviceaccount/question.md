# Kubeconfig for a ServiceAccount

The kubeconfig for this task is `/course/kubeconfig-30/config`. Leave your normal kubeconfig alone.

Add a user `auditor` to the file, whose token is in `/course/kubeconfig-30/token`, and a context `audit` that uses cluster `frankfurt` with that user.

<details>
<summary>Hint</summary>

`set-credentials --token`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl config --kubeconfig=/course/kubeconfig-30/config set-credentials auditor --token=$(cat /course/kubeconfig-30/token)
kubectl config --kubeconfig=/course/kubeconfig-30/config set-context audit --cluster=frankfurt --user=auditor
```

</details>
