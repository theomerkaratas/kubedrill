# A better name

Context `ctx-1` in `/course/kubeconfig/33/config` should be called `staging`.

<details>
<summary>Hint</summary>

`kubectl config rename-context`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl config --kubeconfig /course/kubeconfig/33/config rename-context ctx-1 staging
```

</details>
