source /questions/_shared/exam.sh
fresh_ns px-inv
fresh_dir /course/api-34
node_sh <<'KUBEDRILL_SETUP'
kubectl -n px-inv create deploy zulu --image=nginx:1.27-alpine
kubectl -n px-inv create deploy alpha --image=httpd:2-alpine
KUBEDRILL_SETUP
