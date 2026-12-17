# Runtime and kubelet versions

Write the **container runtime version** of `cka-worker`, as Kubernetes reports it (for example `containerd://x.y.z`), to `/course/nodes-28/runtime` and its **kubelet version** to `/course/nodes-28/kubelet`.

<details>
<summary>Hint</summary>

`kubectl get nodes -o wide`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl get node cka-worker -o jsonpath='{.status.nodeInfo.containerRuntimeVersion}' > /course/nodes-28/runtime
kubectl get node cka-worker -o jsonpath='{.status.nodeInfo.kubeletVersion}' > /course/nodes-28/kubelet
```

</details>
