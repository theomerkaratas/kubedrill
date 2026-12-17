# kubectl does not work at all

There is a second, small cluster on the machine `kube-new`. Log in with `ssh kube-new`.

Nobody can run a single `kubectl` command against it. Troubleshoot it and get it working again, so that this succeeds **on that machine**:

```
kubectl --kubeconfig /etc/kubernetes/admin.conf get nodes
```

There is more than one problem. (This cluster has no CNI plugin, so its node staying `NotReady` is fine.)

<details>
<summary>Hint</summary>

Is the kubelet running? Without it no static Pod starts. Once it runs: `crictl ps -a`, `crictl logs`, and read the API server manifest.

</details>

<details>
<summary>Show solution</summary>

```bash
ssh kube-new "sed -i 's|/etc/kubernetes/pki/ca-missing.crt|/etc/kubernetes/pki/ca.crt|' /etc/kubernetes/manifests/kube-apiserver.yaml && systemctl enable --now kubelet"
for i in $(seq 60); do
  ssh kube-new "kubectl --kubeconfig /etc/kubernetes/admin.conf --request-timeout=5s get nodes" && break
  sleep 4
done
```

</details>
