# Which images does it need?

Save the list of control plane images that kubeadm would use for Kubernetes `v1.35.0` into `/course/kubeadm/49/images.txt`.

<details>
<summary>Hint</summary>

`kubeadm config images`

</details>

<details>
<summary>Show solution</summary>

```bash
kubeadm config images list --kubernetes-version v1.35.0 > /course/kubeadm/49/images.txt
```

</details>
