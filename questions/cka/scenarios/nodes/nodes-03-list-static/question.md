# What is running as a static Pod?

Write the **names of the four kubeadm control plane manifest files** (file names, one per line, sorted) into `/course/nd03/static.txt`. They are the ones starting with `etcd` or `kube-`.

<details>
<summary>Hint 1</summary>

`ls /etc/kubernetes/manifests`

</details>

<details>
<summary>Show solution</summary>

```bash
cd /etc/kubernetes/manifests && ls etcd.yaml kube-*.yaml | sort > /course/nd03/static.txt
```

API server, controller manager, scheduler and etcd.

</details>
