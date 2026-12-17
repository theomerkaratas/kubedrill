# Kernel parameters for kubeadm

This machine is being prepared for a kubeadm installation. These two kernel parameters must have the value `1`, now **and** after a reboot:

- `net.ipv4.ip_forward`
- `net.bridge.bridge-nf-call-iptables`

Put the persistent settings in `/etc/sysctl.d/90-kubedrill.conf`.

<details>
<summary>Hint</summary>

A file in `/etc/sysctl.d/` makes it persistent. `sysctl --system` or `sysctl -p <file>` applies it now.

</details>

<details>
<summary>Show solution</summary>

```bash
printf 'net.ipv4.ip_forward = 1\nnet.bridge.bridge-nf-call-iptables = 1\n' > /etc/sysctl.d/90-kubedrill.conf
sysctl -p /etc/sysctl.d/90-kubedrill.conf
```

</details>
