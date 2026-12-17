kubeadm stores the configuration it built the cluster from, inside the cluster:

```text
kubectl -n kube-system get configmap kubeadm-config -o yaml
```
