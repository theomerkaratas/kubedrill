# Restore etcd after a bad delete

`etcd-lab` is a separate etcd on the control plane at `http://127.0.0.1:23790` (no certificates), run by systemd as `etcd-lab.service`.

Someone deleted all keys under `/shop/`. A snapshot from before is at `/course/examtasks/28/before.db`.

1. Restore the snapshot into the new directory `/var/lib/etcd-lab-restored`
2. Reconfigure `etcd-lab` to use that directory and restart it
3. `etcdctl --endpoints=http://127.0.0.1:23790 get /shop/ --prefix` must show the data again

<details>
<summary>Hint</summary>

`etcdutl snapshot restore <file> --data-dir <dir>`, then `--data-dir` in `/etc/systemd/system/etcd-lab.service`, `systemctl daemon-reload`, `systemctl restart`.

</details>

<details>
<summary>Show solution</summary>

```bash
systemctl stop etcd-lab
etcdutl snapshot restore /course/examtasks/28/before.db --data-dir /var/lib/etcd-lab-restored --initial-cluster default=http://127.0.0.1:23800 --initial-advertise-peer-urls http://127.0.0.1:23800
sed -i 's|--data-dir=/var/lib/etcd-lab |--data-dir=/var/lib/etcd-lab-restored |' /etc/systemd/system/etcd-lab.service
systemctl daemon-reload
systemctl start etcd-lab
etcdctl --endpoints=http://127.0.0.1:23790 get /shop/ --prefix
```

</details>
