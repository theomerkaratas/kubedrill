kube-proxy can implement Services with `iptables`, `ipvs` or `nftables`. Its configuration is a ConfigMap:

```text
kubectl -n kube-system get configmap kube-proxy -o yaml
```
