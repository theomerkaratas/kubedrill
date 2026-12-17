source /questions/_shared/exam.sh
fresh_ns rx-flags
fresh_dir /course/rbac-29
node_sh <<'KUBEDRILL_SETUP'
kubectl -n rx-flags create sa toggler
KUBEDRILL_SETUP
