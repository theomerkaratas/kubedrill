# Which runtime?

Write the container runtime and its version, as the node `cka-worker` reports it, to `/course/nodes/35/runtime.txt`.

<details>
<summary>Hint</summary>

`.status.nodeInfo.containerRuntimeVersion`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl get node cka-worker -o jsonpath='{.status.nodeInfo.containerRuntimeVersion}' > /course/nodes/35/runtime.txt
```

</details>
