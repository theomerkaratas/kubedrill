# Create a cluster from a configuration file

The machine `kube-new` (`ssh kube-new`) should become the control plane of the new staging cluster. A colleague left a kubeadm configuration file for it at `/root/kubeadm-config.yaml`, but it still contains the default names and networks.

On `kube-new`:

1. Change the configuration file, so that the cluster is called `staging`, uses the Service network `10.150.0.0/16` and the Pod network `10.210.0.0/16`
2. Initialize the control plane **using the configuration file**
3. Set up `kubectl` for the user `root`

<details>
<summary>Hint 1</summary>

All three settings are already in the file. You only change their values and tell kubeadm to read the file.

</details>

<details>
<summary>Hint 2</summary>

Edit `clusterName`, `serviceSubnet` and `podSubnet`, then `kubeadm init --config <file>`.

</details>

<details>
<summary>Show solution</summary>

```bash
ssh kube-new
cat /root/kubeadm-config.yaml

sed -i -e 's|clusterName: .*|clusterName: staging|' \
       -e 's|serviceSubnet: .*|serviceSubnet: 10.150.0.0/16|' \
       -e 's|podSubnet: .*|podSubnet: 10.210.0.0/16|' /root/kubeadm-config.yaml

kubeadm init --config /root/kubeadm-config.yaml

mkdir -p $HOME/.kube
cp /etc/kubernetes/admin.conf $HOME/.kube/config

kubectl get service kubernetes   # first address of the Service network
exit
```

In the exam you would edit the file with `vim`. `kubeadm config print init-defaults` shows what such a file looks like if you ever have to write one.

</details>
