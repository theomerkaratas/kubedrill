# Read the CoreDNS configuration

Look at the DNS setup of this cluster, without changing it:

1. Write the **name of the ConfigMap** which holds the Corefile into `/course/sv10/configmap.txt`
2. Write the **cluster domain** that CoreDNS answers for into `/course/sv10/domain.txt`

<details>
<summary>Hint 1</summary>

`kubectl -n kube-system get configmaps`

</details>

<details>
<summary>Hint 2</summary>

Look at the line starting with `kubernetes` in the Corefile.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n kube-system get configmap coredns -o yaml
echo coredns > /course/sv10/configmap.txt
echo cluster.local > /course/sv10/domain.txt
```

When DNS misbehaves in the exam, this ConfigMap and the logs of the CoreDNS Pods are the two places to look.

</details>
