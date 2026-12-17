source /questions/_shared/exam.sh
fresh_ns vx-blog
fresh_dir /course/volume-31
node_sh <<'KUBEDRILL_SETUP'
kubectl -n vx-blog create deploy blog --image=nginx:1.27-alpine
KUBEDRILL_SETUP
