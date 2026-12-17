source /questions/_shared/exam.sh
fresh_ns hx-lint
fresh_dir /course/helm-88
learn_chart /course/helm-88/chart
node_sh <<'KUBEDRILL_SETUP'
sed -i 's/| quote/| quot/' /course/helm-88/chart/templates/configmap.yaml
KUBEDRILL_SETUP
