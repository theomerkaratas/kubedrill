# Three version numbers, and why upgrades have an order

Collect the three numbers for this cluster, each in the form `v1.2.3`:

1. The version of the kubeadm binary, into `/course/ka20/kubeadm.txt`
2. The version of the running API server, into `/course/ka20/apiserver.txt`
3. The version of the kubelet on node `cka-worker`, into `/course/ka20/worker.txt`

Then answer for yourself: if you wanted to move this cluster one minor version up, which of the three would you change first, and which last?

<details>
<summary>Hint 1</summary>

`kubeadm version -o short` and `kubectl version`

</details>

<details>
<summary>Hint 2</summary>

`kubectl get node cka-worker -o jsonpath='{.status.nodeInfo.kubeletVersion}'`

</details>

<details>
<summary>Show solution</summary>

```bash
kubeadm version -o short > /course/ka20/kubeadm.txt
kubectl version -o json | awk -F'"' '/serverVersion/ {s=1} s && /gitVersion/ {print $4; exit}' > /course/ka20/apiserver.txt
kubectl get node cka-worker -o jsonpath='{.status.nodeInfo.kubeletVersion}' > /course/ka20/worker.txt
```

First the kubeadm binary, then the API server (with `kubeadm upgrade apply`), and the kubelets last. If you did the kubelet first, it would be newer than the API server, which is the one thing that is not allowed.

</details>
