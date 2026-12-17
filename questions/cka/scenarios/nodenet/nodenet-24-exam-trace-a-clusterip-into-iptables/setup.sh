source /questions/_shared/exam.sh
fresh_ns yx-nat
fresh_dir /course/nodenet-24
node_sh <<'KUBEDRILL_SETUP'
kubectl -n yx-nat create deploy inventory --image=nginx:1.27-alpine
kubectl -n yx-nat expose deploy inventory --port=80
kubectl -n yx-nat rollout status deploy inventory --timeout=180s
KUBEDRILL_SETUP
