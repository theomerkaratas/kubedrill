# Teach CoreDNS a second domain

Update the **CoreDNS** configuration of the cluster, so that names under `drill.internal` resolve exactly like names under `cluster.local`, in addition to it.

Pod `dns-probe` in Namespace `k-dns` is there for testing. Both must work:

```
kubectl -n k-dns exec dns-probe -- nslookup kubernetes.default.svc.cluster.local
kubectl -n k-dns exec dns-probe -- nslookup kubernetes.default.svc.drill.internal
```

<details>
<summary>Hint</summary>

`kubectl -n kube-system edit configmap coredns`. The `kubernetes` plugin takes a list of zones. Restart the Deployment if you don't want to wait for the reload.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n kube-system get configmap coredns -o yaml | sed 's/kubernetes cluster.local/kubernetes cluster.local drill.internal/' | kubectl apply -f -
kubectl -n kube-system rollout restart deployment coredns
kubectl -n kube-system rollout status deployment coredns --timeout=180s
```

</details>
