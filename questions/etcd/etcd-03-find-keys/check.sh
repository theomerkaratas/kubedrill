source /questions/_shared/etcd.sh
file_is() { [ "$(cp_run "tr -d '[:space:]' < /course/etcd3/$1")" = "$2" ]; }
check "key.txt contains the etcd key of Secret db-pass" file_is key.txt /registry/secrets/etcd-explore/db-pass
check "count.txt contains the number of Secrets stored for the Namespace" file_is count.txt 4
