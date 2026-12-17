# Which server is that?

Write the API server URL used by context `blue` in `/course/kubeconfig/34/config` to `/course/kubeconfig/34/server.txt`.

<details>
<summary>Hint</summary>

`kubectl config view --minify --context=blue`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl config --kubeconfig /course/kubeconfig/34/config view --minify --context=blue -o jsonpath='{.clusters[0].cluster.server}' > /course/kubeconfig/34/server.txt
```

</details>
