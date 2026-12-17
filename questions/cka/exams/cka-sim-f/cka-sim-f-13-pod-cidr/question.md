# The Pod network of the cluster

Before a CNI plugin is installed you need the cluster-wide Pod network. Find the `podSubnet` this cluster was created with and write only the CIDR (`x.x.x.x/x`) into `/course/sim-f/13/pod-cidr`.

Use the `kubeadm-config` ConfigMap. The per-node `podCIDR` is not what is asked for.

<details>
<summary>Hint</summary>

`kubectl -n kube-system get configmap kubeadm-config -o yaml`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n kube-system get configmap kubeadm-config -o yaml | awk '/podSubnet:/ {print $2}' > /course/sim-f/13/pod-cidr
```

</details>
