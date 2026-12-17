source /questions/_shared/learn.sh
check "The key location" on "$CONTROLPLANE" "grep -q '/etc/kubernetes/pki/etcd/server.key' /course/sim-b/8/etcd.txt"
date_ok() { on "$CONTROLPLANE" 'grep -qF "$(openssl x509 -noout -enddate -in /etc/kubernetes/pki/etcd/server.crt | cut -d= -f2)" /course/sim-b/8/etcd.txt'; }
check "The expiration date" date_ok
check "Client certificate authentication is enabled" on "$CONTROLPLANE" "grep -Eqiw 'yes|true|enabled' /course/sim-b/8/etcd.txt"
