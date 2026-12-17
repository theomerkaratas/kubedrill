You do not need etcdctl installed on the node. The etcd Pod has it:

```text
kubectl -n kube-system exec etcd-cka-control-plane -- etcdctl <flags> endpoint health
```
