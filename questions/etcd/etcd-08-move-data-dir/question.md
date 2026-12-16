# Moving house

The disk holding `/var/lib` is being replaced. etcd has to store its data in `/srv/etcd-lab-data` from now on.

This exercise uses `etcd-lab`, a separate etcd running as a systemd service on the control plane. **The etcd of the cluster is not involved.** It listens on `http://127.0.0.1:23790`, so no certificates are needed:

```bash
etcdctl --endpoints=http://127.0.0.1:23790 get "" --prefix --keys-only
```

1. Move the data of `etcd-lab` from `/var/lib/etcd-lab` to `/srv/etcd-lab-data`
2. Reconfigure the service to use the new location
3. All existing keys must still be there

<details>
<summary>Hint 1</summary>

Do not copy the files of a running database. Stop the service first.

</details>

<details>
<summary>Hint 2</summary>

Stop, move, change `--data-dir` in `/etc/systemd/system/etcd-lab.service`, `daemon-reload`, start. etcd wants its data directory to have mode `700`; `mv` and `cp -a` keep that.

</details>

<details>
<summary>Show solution</summary>

```bash
systemctl stop etcd-lab
mv /var/lib/etcd-lab /srv/etcd-lab-data
sed -i 's|--data-dir=/var/lib/etcd-lab |--data-dir=/srv/etcd-lab-data |' /etc/systemd/system/etcd-lab.service
systemctl daemon-reload
systemctl start etcd-lab

etcdctl --endpoints=http://127.0.0.1:23790 get /inventory/servers
```

If you only change the path and forget to move the data, etcd starts happily with a new, empty database. Always check for your keys afterwards.

</details>
