# Ask a node about itself

Write the **container runtime and its version** of node `cka-worker` into `/course/mo09/runtime.txt`, exactly as Kubernetes reports it (it looks like `name://version`).

<details>
<summary>Hint 1</summary>

`kubectl get nodes -o wide` has a column for it.

</details>

<details>
<summary>Hint 2</summary>

`-o jsonpath='{.status.nodeInfo.containerRuntimeVersion}'`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl get node cka-worker -o jsonpath='{.status.nodeInfo.containerRuntimeVersion}' > /course/mo09/runtime.txt
```

When a node misbehaves, this tells you whether to reach for `crictl` and which runtime logs to read.

</details>
