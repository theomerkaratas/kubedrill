# Install a package and enable its service

The machine `kube-new` (`ssh kube-new`) is being prepared for a cluster. A Debian package for the runtime shim is waiting there as `/root/cri-shim_1.4.0.deb`. On that machine:

1. Install the package
2. Make sure its service `cri-shim` is **running** and **enabled** at boot
3. Enable IPv4 forwarding **persistently**, in a file under `/etc/sysctl.d/`

<details>
<summary>Hint</summary>

`dpkg -i`, `systemctl enable --now`, and `sysctl --system` to load the file.

</details>

<details>
<summary>Show solution</summary>

```bash
ssh kube-new "dpkg -i /root/cri-shim_1.4.0.deb && systemctl daemon-reload && systemctl enable --now cri-shim && echo 'net.ipv4.ip_forward = 1' > /etc/sysctl.d/99-kubedrill-forward.conf"
```

</details>
