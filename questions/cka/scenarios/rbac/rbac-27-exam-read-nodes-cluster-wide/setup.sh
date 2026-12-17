source /questions/_shared/exam.sh
fresh_ns rx-mon
fresh_dir /course/rbac-27
node_sh <<'KUBEDRILL_SETUP'
kubectl delete clusterrolebinding rx-node-reader --ignore-not-found
kubectl delete clusterrole rx-node-reader --ignore-not-found
kubectl -n rx-mon create sa inventory
KUBEDRILL_SETUP
