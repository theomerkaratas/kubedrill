source /questions/_shared/exam.sh
fresh_ns tx-team
fresh_dir /course/troubleshoot-39
node_sh <<'KUBEDRILL_SETUP'
kubectl -n tx-team create quota team-quota --hard=pods=2
sleep 3
kubectl -n tx-team create deploy worker --image=nginx:1.27-alpine --replicas=4
KUBEDRILL_SETUP
