source /questions/_shared/exam.sh
fresh_dir /course/etcd-27
source /questions/_shared/etcd.sh
new_etcd_lab
node_sh <<'KUBEDRILL_SETUP'
e="etcdctl --endpoints=http://127.0.0.1:23790"
$e put /other a
$e snapshot save /course/etcd-27/monday.db
$e put /billing/customers 3182
$e snapshot save /course/etcd-27/tuesday.db
$e del /billing/customers
$e compact $($e get x -w json | grep -o '"revision":[0-9]*' | cut -d: -f2) --physical
command -v etcdutl >/dev/null
$e defrag
$e snapshot save /course/etcd-27/wednesday.db
KUBEDRILL_SETUP
