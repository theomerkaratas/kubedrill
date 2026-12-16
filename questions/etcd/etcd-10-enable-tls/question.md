# Lock it down

`etcd-lab`, a separate etcd running as a systemd service on the control plane, serves its data over plain HTTP to anyone who asks. **The etcd of the cluster is not involved.**

A CA certificate, a certificate and a key are waiting in `/course/etcd10`. The same certificate and key can be used by the server and by you as a client.

Reconfigure `/etc/systemd/system/etcd-lab.service` so that:

1. Clients are served on `https://127.0.0.1:23790` with `server.crt` and `server.key`
2. Clients **must** present a certificate signed by `ca.crt`
3. Plain HTTP no longer works, and the existing data is kept

<details>
<summary>Hint 1</summary>

The etcd of the cluster is already configured this way. Look at how in `/etc/kubernetes/manifests/etcd.yaml`.

</details>

<details>
<summary>Hint 2</summary>

Change both client URLs to `https` and add `--cert-file`, `--key-file`, `--trusted-ca-file` and `--client-cert-auth=true`. Leave the peer URLs alone.

</details>

<details>
<summary>Show solution</summary>

```bash
U=/etc/systemd/system/etcd-lab.service
D=/course/etcd10
sed -i "s|http://127.0.0.1:23790|https://127.0.0.1:23790|g; s|^ExecStart=/usr/local/bin/etcd |&--cert-file=$D/server.crt --key-file=$D/server.key --trusted-ca-file=$D/ca.crt --client-cert-auth=true |" $U
systemctl daemon-reload
systemctl restart etcd-lab

etcdctl --endpoints=https://127.0.0.1:23790 --cacert=$D/ca.crt --cert=$D/server.crt --key=$D/server.key get /payments/provider
```

Without `--client-cert-auth=true` the traffic would be encrypted, but anybody could still read everything.

</details>
