source /questions/_shared/exam.sh
fresh_dir /course/nodes-21
node_sh <<'KUBEDRILL_SETUP'
rm -f /etc/kubernetes/manifests/nx-status.yaml
for i in $(seq 20); do kubectl get pod nx-status-cka-control-plane >/dev/null 2>&1 || break; sleep 3; done
KUBEDRILL_SETUP
