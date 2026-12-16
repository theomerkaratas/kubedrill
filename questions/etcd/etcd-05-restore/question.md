# Everything is gone

Someone ran `etcdctl del /shop --prefix` against production. Luckily there is a snapshot from before, in `/course/etcd5/backup.db`.

This exercise uses `etcd-lab`, a separate etcd running as a systemd service on the control plane. **The etcd of the cluster is not involved.** It listens on `http://127.0.0.1:23790`, so no certificates are needed:

```bash
etcdctl --endpoints=http://127.0.0.1:23790 get "" --prefix --keys-only
```

1. Restore the snapshot into the new data directory `/var/lib/etcd-lab-restored`
2. Reconfigure the service (`/etc/systemd/system/etcd-lab.service`) to use that directory, and restart it
3. Verify that the keys below `/shop` are back

<details>
<summary>Hint 1</summary>

Restoring is done with `etcdutl` and only writes files. The running etcd does not notice until you point it at the new directory.

</details>

<details>
<summary>Hint 2</summary>

`etcdutl snapshot restore <file> --data-dir <dir>`, change `--data-dir` in the unit, then `systemctl daemon-reload` and `systemctl restart etcd-lab`.

</details>

<details>
<summary>Show solution</summary>

```bash
systemctl stop etcd-lab
etcdutl snapshot restore /course/etcd5/backup.db --data-dir /var/lib/etcd-lab-restored \
  --initial-advertise-peer-urls http://127.0.0.1:23800 \
  --initial-cluster default=http://127.0.0.1:23800

sed -i 's|--data-dir=/var/lib/etcd-lab |--data-dir=/var/lib/etcd-lab-restored |' /etc/systemd/system/etcd-lab.service
systemctl daemon-reload
systemctl start etcd-lab

etcdctl --endpoints=http://127.0.0.1:23790 get /shop --prefix
```

Always restore into a **new** directory. The old one stays untouched in case the snapshot turns out to be the wrong one.

</details>
