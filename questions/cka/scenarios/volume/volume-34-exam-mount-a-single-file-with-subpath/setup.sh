source /questions/_shared/exam.sh
fresh_ns vx-web
fresh_dir /course/volume-34
node_sh <<'KUBEDRILL_SETUP'
kubectl -n vx-web create configmap robots --from-literal=robots.txt='Disallow: /admin'
KUBEDRILL_SETUP
