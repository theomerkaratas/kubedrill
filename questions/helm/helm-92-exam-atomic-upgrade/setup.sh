source /questions/_shared/exam.sh
fresh_ns hx-safe
fresh_dir /course/helm-92
learn_chart /course/helm-92/chart
node_sh <<'KUBEDRILL_SETUP'
helm install api-docs /course/helm-92/chart -n hx-safe --wait
KUBEDRILL_SETUP
