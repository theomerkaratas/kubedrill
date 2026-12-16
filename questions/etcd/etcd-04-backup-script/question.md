# Backups that don't depend on you

Write a script `/course/etcd4/backup.sh` which saves a snapshot of the cluster's etcd to `/course/etcd4/backups/latest.db`.

1. The script must be executable
2. It must work in a clean environment, like it would when started by cron: do not rely on variables exported in your shell

**Check answer** runs your script and verifies the snapshot it creates.

<details>
<summary>Hint 1</summary>

Put the endpoint and all three certificate flags into the script itself.

</details>

<details>
<summary>Hint 2</summary>

`etcdctl snapshot save <file> --endpoints=... --cacert=... --cert=... --key=...`

</details>

<details>
<summary>Show solution</summary>

```bash
cat > /course/etcd4/backup.sh <<'EOF'
#!/bin/sh
set -e
etcdctl snapshot save /course/etcd4/backups/latest.db \
  --endpoints=https://127.0.0.1:2379 \
  --cacert=/etc/kubernetes/pki/etcd/ca.crt \
  --cert=/etc/kubernetes/pki/etcd/server.crt \
  --key=/etc/kubernetes/pki/etcd/server.key
EOF
chmod +x /course/etcd4/backup.sh

/course/etcd4/backup.sh
etcdutl snapshot status /course/etcd4/backups/latest.db -w table
```

A backup you have never verified is not a backup. `etcdutl snapshot status` is the cheapest test there is.

</details>
