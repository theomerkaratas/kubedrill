source /questions/_shared/exam.sh
fresh_ns hx-shop
fresh_dir /course/helm-91
learn_chart /course/helm-91/chart
node_sh <<'KUBEDRILL_SETUP'
printf 'replicas: 6\nmessage: shop-production\n' > /course/helm-91/prod.yaml
KUBEDRILL_SETUP
