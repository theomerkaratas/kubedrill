# Surgical recovery

Key `/config/license` was deleted by mistake this morning. It is contained in last night's snapshot `/course/etcd9/nightly.db`.

Since then other keys have been written, for example `/config/last-deploy`. **They must not be lost**, so you cannot simply restore the snapshot over the running etcd.

This exercise uses `etcd-lab`, a separate etcd running as a systemd service on the control plane. **The etcd of the cluster is not involved.** It listens on `http://127.0.0.1:23790`, so no certificates are needed:

```bash
etcdctl --endpoints=http://127.0.0.1:23790 get "" --prefix --keys-only
```

Bring back `/config/license` with its original value, and keep everything else.

<details>
<summary>Hint 1</summary>

A snapshot can be restored anywhere. Nothing stops you from starting a second, temporary etcd on it.

</details>

<details>
<summary>Hint 2</summary>

Restore into a temporary directory, run `etcd` on other ports, read the key from there and `put` it into the running etcd.

</details>

<details>
<summary>Show solution</summary>

```bash
TMP=$(mktemp -d)
etcdutl snapshot restore /course/etcd9/nightly.db --data-dir $TMP/data

etcd --data-dir $TMP/data \
  --listen-client-urls http://127.0.0.1:33790 --advertise-client-urls http://127.0.0.1:33790 \
  --listen-peer-urls http://127.0.0.1:33800 > $TMP/log 2>&1 &
PID=$!
for i in $(seq 20); do etcdctl --endpoints=http://127.0.0.1:33790 endpoint health 2>/dev/null && break; sleep 1; done

VALUE=$(etcdctl --endpoints=http://127.0.0.1:33790 get /config/license --print-value-only)
etcdctl --endpoints=http://127.0.0.1:23790 put /config/license "$VALUE"

kill $PID; wait $PID || true
rm -rf $TMP
```

A full restore would have brought back the license and thrown away `/config/last-deploy`.

</details>
