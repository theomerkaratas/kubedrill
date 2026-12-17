# A legacy hostname in cluster DNS

An application has the hostname `mainframe.corp.test` compiled in. It must resolve to `10.99.42.7` for every Pod in the cluster.

1. Save the current CoreDNS ConfigMap as YAML to `/course/hard/8/coredns-before.yaml` first
2. Make the change in CoreDNS. Normal cluster DNS must keep working

Pod `resolver` in Namespace `hard-dns` is there for testing.

<details>
<summary>Hint</summary>

Look at the `hosts` plugin of CoreDNS, and at what `fallthrough` does.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n kube-system get configmap coredns -o yaml > /course/hard/8/coredns-before.yaml
kubectl -n kube-system get configmap coredns -o yaml | sed '/^ *kubernetes cluster.local/i\        hosts {\n           10.99.42.7 mainframe.corp.test\n           fallthrough\n        }' | kubectl apply -f -
kubectl -n kube-system rollout restart deploy coredns
kubectl -n kube-system rollout status deploy coredns --timeout=180s
```

</details>
