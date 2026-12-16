# Broken after a config change

A colleague edited `/etc/systemd/system/etcd-lab.service` and went on holiday. Since then etcd does not come up.

This exercise uses `etcd-lab`, a separate etcd running as a systemd service on the control plane. **The etcd of the cluster is not involved.**

1. Find out what is wrong and fix it. Clients expect etcd on `http://127.0.0.1:23790`
2. Do not delete or move the data directory

<details>
<summary>Hint 1</summary>

`systemctl status etcd-lab` and `journalctl -u etcd-lab -n 30`

</details>

<details>
<summary>Hint 2</summary>

There are two mistakes. Fixing the first gets the process running, but check which port it then listens on: `ss -ltnp | grep etcd`

</details>

<details>
<summary>Show solution</summary>

```bash
journalctl -u etcd-lab -n 15 --no-pager

# 1. --advertize-client-urls -> --advertise-client-urls    2. port 23709 -> 23790
sed -i -e 's/advertize/advertise/' -e 's/23709/23790/' /etc/systemd/system/etcd-lab.service
systemctl daemon-reload
systemctl reset-failed etcd-lab 2>/dev/null || true
systemctl restart etcd-lab

etcdctl --endpoints=http://127.0.0.1:23790 get /app/status
```

After editing a unit file, `systemctl daemon-reload` is required. Without it systemd restarts the service with the old, broken command line.

</details>
