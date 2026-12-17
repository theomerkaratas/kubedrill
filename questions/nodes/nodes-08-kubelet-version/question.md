# Which version is each node on?

Write the kubelet version of node `cka-worker` (like `v1.2.3`) into `/course/nd08/version.txt`.

<details>
<summary>Hint 1</summary>

`kubectl get nodes`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl get node cka-worker -o jsonpath='{.status.nodeInfo.kubeletVersion}' > /course/nd08/version.txt
```

The kubelet may be older than the API server, but never newer.

</details>
