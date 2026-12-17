# What was this cluster built with?

kubeadm stores the configuration it used inside the cluster. Save that `ClusterConfiguration` (only the YAML of it) to `/course/kubeadm/51/cluster.yaml`.

<details>
<summary>Hint</summary>

`kubectl -n kube-system get configmap kubeadm-config -o yaml`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n kube-system get configmap kubeadm-config -o jsonpath='{.data.ClusterConfiguration}' > /course/kubeadm/51/cluster.yaml
```

</details>
