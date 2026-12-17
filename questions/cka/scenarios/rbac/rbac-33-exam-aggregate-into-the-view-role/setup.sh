source /questions/_shared/exam.sh
fresh_dir /course/rbac-33
node_sh <<'KUBEDRILL_SETUP'
kubectl delete clusterrole rx-view-storage --ignore-not-found
sleep 3
KUBEDRILL_SETUP
