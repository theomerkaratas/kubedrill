source /questions/_shared/exam.sh
fresh_ns sx-fast
fresh_dir /course/scheduling-29
node_sh <<'KUBEDRILL_SETUP'
kubectl -n sx-fast run cache --image=nginx:1.27-alpine -l app=cache
KUBEDRILL_SETUP
