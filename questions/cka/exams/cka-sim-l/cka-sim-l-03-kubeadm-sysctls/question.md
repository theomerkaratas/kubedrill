# Kernel settings for kubeadm

The machine `kube-new` (`ssh kube-new`) will become a Kubernetes node. Configure the following parameters on it so that they **persist across reboots**, in a file under `/etc/sysctl.d/`:

- `net.bridge.bridge-nf-call-iptables = 1`
- `net.bridge.bridge-nf-call-ip6tables = 1`
- `net.ipv4.ip_forward = 1`
- `net.ipv4.conf.all.forwarding = 1`

<details>
<summary>Hint</summary>

Search the docs for "container runtimes": the prerequisites show the file. `sysctl --system` applies it.

</details>

<details>
<summary>Show solution</summary>

```bash
ssh kube-new "printf '%s\n' 'net.bridge.bridge-nf-call-iptables = 1' 'net.bridge.bridge-nf-call-ip6tables = 1' 'net.ipv4.ip_forward = 1' 'net.ipv4.conf.all.forwarding = 1' > /etc/sysctl.d/99-kubedrill-k8s.conf; sysctl --system >/dev/null 2>&1 || true"
```

</details>
