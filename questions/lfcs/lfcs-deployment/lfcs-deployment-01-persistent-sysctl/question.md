# Set a kernel parameter now and after a reboot

The range of local ports the kernel uses for outgoing connections is too wide for this server.

- Set `net.ipv4.ip_local_port_range` to `20000 40000`, effective immediately
- Make the setting persistent in a file called `/etc/sysctl.d/90-lfcs-ports.conf`

<details>
<summary>Hint</summary>

`sysctl -p <file>` loads one file, `sysctl --system` loads all of them.

</details>

<details>
<summary>Show solution</summary>

```bash
echo 'net.ipv4.ip_local_port_range = 20000 40000' > /etc/sysctl.d/90-lfcs-ports.conf
sysctl -p /etc/sysctl.d/90-lfcs-ports.conf
sysctl net.ipv4.ip_local_port_range
```

</details>
