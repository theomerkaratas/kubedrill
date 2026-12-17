# etcd does not start

This task uses `etcd-lab`, a separate etcd on the control plane at `http://127.0.0.1:23790` (no certificates). The etcd of the cluster is not touched.

`etcd-lab` stopped working after someone edited its unit file. Make it run again, with its existing data.

<details>
<summary>Hint</summary>

`systemctl status etcd-lab` and `journalctl -u etcd-lab`.

</details>

<details>
<summary>Show solution</summary>

```bash
sed -i 's/--listen-client-urlz/--listen-client-urls/' /etc/systemd/system/etcd-lab.service
systemctl daemon-reload
systemctl reset-failed etcd-lab
systemctl restart etcd-lab
```

</details>
