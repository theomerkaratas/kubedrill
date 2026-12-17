source /questions/_shared/exam.sh
fresh_ns hx-crm
fresh_dir /course/helm-82
learn_chart /course/helm-82/chart
node_sh <<'KUBEDRILL_SETUP'
helm install portal /course/helm-82/chart -n hx-crm --set message=crm-eu
KUBEDRILL_SETUP
