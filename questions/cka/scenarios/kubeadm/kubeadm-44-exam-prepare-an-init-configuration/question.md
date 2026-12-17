# Prepare an init configuration

Create `/course/kubeadm-44/init.yaml`, a kubeadm configuration for a new cluster, starting from kubeadm's defaults. The Pod subnet must be `10.250.0.0/16`. The file must pass kubeadm's own validation. **Do not run `kubeadm init`.**

<details>
<summary>Hint</summary>

`kubeadm config print init-defaults` and `kubeadm config validate`. The Pod subnet lives under `networking`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubeadm config print init-defaults > /course/kubeadm-44/init.yaml
sed -i '/serviceSubnet:/a\  podSubnet: 10.250.0.0/16' /course/kubeadm-44/init.yaml
kubeadm config validate --config /course/kubeadm-44/init.yaml
```

</details>
