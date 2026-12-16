source /questions/_shared/etcd.sh
new_etcd_lab --quota-backend-bytes=16777216
lab put /app/owner platform-team
cp_run 'v=$(head -c 600000 /dev/zero | tr "\0" x)
  for i in $(seq 300); do
    printf %s "$v" | etcdctl --endpoints=http://127.0.0.1:23790 --command-timeout=5s put /app/cache >/dev/null 2>&1 || break
    [ $((i % 10)) -eq 0 ] && sleep 1
  done
  for i in $(seq 15); do
    etcdctl --endpoints=http://127.0.0.1:23790 alarm list | grep -q NOSPACE && exit 0
    sleep 1
  done
  echo "could not fill up etcd"; exit 1'
