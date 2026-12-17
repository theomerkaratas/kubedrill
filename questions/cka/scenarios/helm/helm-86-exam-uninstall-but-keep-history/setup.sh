source /questions/_shared/exam.sh
fresh_ns hx-legacy
fresh_dir /course/helm-86
learn_chart /course/helm-86/chart
node_sh <<'KUBEDRILL_SETUP'
helm install old-portal /course/helm-86/chart -n hx-legacy
KUBEDRILL_SETUP
