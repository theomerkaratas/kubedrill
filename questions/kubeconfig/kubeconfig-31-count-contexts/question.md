# Which contexts are in this file?

Write the names of all contexts in `/course/kubeconfig/31/config` to `/course/kubeconfig/31/contexts.txt`, one per line.

<details>
<summary>Hint</summary>

`kubectl config get-contexts -o name`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl config --kubeconfig /course/kubeconfig/31/config get-contexts -o name > /course/kubeconfig/31/contexts.txt
```

</details>
