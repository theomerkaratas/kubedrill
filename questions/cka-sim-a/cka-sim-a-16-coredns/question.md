# Custom DNS domain

The CoreDNS configuration needs a change:

1. Store a backup of the existing configuration as YAML in `/course/sim-a/16/coredns-backup.yaml`, so it could be restored quickly
2. Update CoreDNS so that `SERVICE.NAMESPACE.svc.corp-internal` resolves to the same address as `SERVICE.NAMESPACE.svc.cluster.local`. Both must work

Test it from a Pod with image `busybox:1.36`, for example `nslookup kubernetes.default.svc.corp-internal`.

<details>
<summary>Hint</summary>

The Corefile is in a ConfigMap in `kube-system`. Look at the line which starts with `kubernetes`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n kube-system get configmap coredns -o yaml > /course/sim-a/16/coredns-backup.yaml
kubectl -n kube-system get configmap coredns -o yaml | sed 's/kubernetes cluster.local/kubernetes corp-internal cluster.local/' | kubectl apply -f -
kubectl -n kube-system rollout restart deploy coredns
kubectl -n kube-system rollout status deploy coredns --timeout=180s
```

</details>
