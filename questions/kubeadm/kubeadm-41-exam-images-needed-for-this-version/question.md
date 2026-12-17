# Images needed for this version

For an air-gapped copy of this cluster, write the list of images kubeadm needs for the control plane at its **current** version to `/course/kubeadm-41/images`, one image per line.

<details>
<summary>Hint</summary>

`kubeadm config images --help`

</details>

<details>
<summary>Show solution</summary>

```bash
kubeadm config images list --kubernetes-version $(kubeadm version -o short) > /course/kubeadm-41/images
```

</details>
