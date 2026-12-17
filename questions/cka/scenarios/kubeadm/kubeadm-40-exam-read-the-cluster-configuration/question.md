# Read the cluster configuration

Before peering this cluster with another network, document its ranges. Write the Pod subnet to `/course/kubeadm-40/pods` and the Service subnet to `/course/kubeadm-40/services`, one CIDR per file.

<details>
<summary>Hint</summary>

kubeadm stores its ClusterConfiguration in a ConfigMap in `kube-system`.

</details>

<details>
<summary>Show solution</summary>

```bash
c=$(kubectl -n kube-system get cm kubeadm-config -o jsonpath='{.data.ClusterConfiguration}')
awk '/podSubnet:/{print $2}' <<<"$c" > /course/kubeadm-40/pods
awk '/serviceSubnet:/{print $2}' <<<"$c" > /course/kubeadm-40/services
```

</details>
