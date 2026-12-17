# Which range do Services get?

Write the **Service CIDR** of this cluster to `/course/nodenet/33/cidr.txt`.

<details>
<summary>Hint</summary>

`grep service-cluster-ip-range /etc/kubernetes/manifests/kube-apiserver.yaml`

</details>

<details>
<summary>Show solution</summary>

```bash
grep -- --service-cluster-ip-range /etc/kubernetes/manifests/kube-apiserver.yaml | cut -d= -f2 > /course/nodenet/33/cidr.txt
```

</details>
