# The new node is NotReady

A control plane has just been initialized with kubeadm on `kube-new` (`ssh kube-new`), and `kubectl` already works there. But the node is `NotReady`, because nobody has installed a pod network yet.

The manifest of the CNI plugin is at `/root/cni.yaml` on `kube-new`. It contains the placeholder `CHANGE_ME` where the Pod network CIDR belongs.

1. Find out which Pod network CIDR this cluster was initialized with
2. Put it into the manifest and install the CNI plugin
3. The node must become `Ready`

<details>
<summary>Hint 1</summary>

kubeadm stored the configuration it was run with inside the cluster.

</details>

<details>
<summary>Hint 2</summary>

`kubectl -n kube-system get configmap kubeadm-config -o yaml`. Replace `CHANGE_ME` with the `podSubnet`, then `kubectl apply -f`.

</details>

<details>
<summary>Show solution</summary>

```bash
ssh kube-new
kubectl get nodes
kubectl describe node kube-new | grep -i 'network'      # cni plugin not initialized

kubectl -n kube-system get configmap kubeadm-config -o yaml | grep podSubnet

grep -n CHANGE_ME /root/cni.yaml
sed -i 's|CHANGE_ME|10.230.0.0/16|' /root/cni.yaml
kubectl apply -f /root/cni.yaml

kubectl wait --for=condition=Ready node/kube-new --timeout=120s
kubectl get nodes
exit
```

The CIDR is also visible as `--cluster-cidr` in `/etc/kubernetes/manifests/kube-controller-manager.yaml`.

</details>
