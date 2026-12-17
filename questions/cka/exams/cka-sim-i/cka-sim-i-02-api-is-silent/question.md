# The API server does not answer

There is a second, small cluster on the machine `kube-new`. Log in with `ssh kube-new`.

No `kubectl` command works against it. Troubleshoot it and get it back into a working state, so that this succeeds **on that machine**:

```
kubectl --kubeconfig /etc/kubernetes/admin.conf get nodes
```

There is more than one problem. (The cluster has no CNI plugin, so its node staying `NotReady` is fine.)

<details>
<summary>Hint</summary>

Start at the bottom: is the kubelet running? Then `crictl ps -a` and the logs of the API server. What does it need to connect to?

</details>

<details>
<summary>Show solution</summary>

```bash
ssh kube-new "sed -i -E 's|(--etcd-servers=https://127.0.0.1):2397|\1:2379|' /etc/kubernetes/manifests/kube-apiserver.yaml && systemctl enable --now kubelet"
for i in $(seq 60); do
  ssh kube-new "kubectl --kubeconfig /etc/kubernetes/admin.conf --request-timeout=5s get nodes" && break
  sleep 4
done
```

</details>
