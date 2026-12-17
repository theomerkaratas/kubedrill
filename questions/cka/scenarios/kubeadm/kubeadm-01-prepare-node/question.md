# Prepare a new machine

A new machine called `node01` will join the cluster next week. containerd, kubeadm and kubelet are already installed on it, but two prerequisites are missing. You can reach it with `ssh node01`.

On `node01`:

1. Enable IPv4 packet forwarding **now**
2. Make sure it stays enabled after a reboot, using the file `/etc/sysctl.d/k8s.conf`
3. Make sure the `kubelet` service is started automatically at boot

> Do not join the machine to a cluster yet.

<details>
<summary>Hint 1</summary>

Each requirement has a "now" side and an "after reboot" side. Kernel settings are handled by `sysctl`, services by `systemctl`.

</details>

<details>
<summary>Hint 2</summary>

Write `net.ipv4.ip_forward = 1` into the file and load it with `sysctl --system`. For the kubelet: `systemctl enable`.

</details>

<details>
<summary>Show solution</summary>

```bash
ssh node01
sysctl net.ipv4.ip_forward
systemctl is-enabled kubelet || true

echo 'net.ipv4.ip_forward = 1' > /etc/sysctl.d/k8s.conf
sysctl --system
sysctl net.ipv4.ip_forward

systemctl enable kubelet
exit
```

`sysctl -w` only changes the running kernel, and a file in `/etc/sysctl.d/` is only read at boot or by `sysctl --system`. You need both effects. In the same way, `systemctl start` is about now and `systemctl enable` is about the next boot.

The kubelet will keep restarting until `kubeadm init` or `kubeadm join` has written its configuration. That is normal.

</details>
