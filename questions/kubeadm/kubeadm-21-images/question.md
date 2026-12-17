# Which images does a control plane need?

Save the list of images that kubeadm uses for a control plane to `/course/ax21/images.txt`.

<details>
<summary>Hint 1</summary>

`kubeadm config images --help`

</details>

<details>
<summary>Show solution</summary>

```bash
kubeadm config images list > /course/ax21/images.txt 2>/dev/null
```

The list has the API server, controller manager, scheduler, kube-proxy, etcd, CoreDNS and pause.

</details>
