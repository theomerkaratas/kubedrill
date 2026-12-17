source /questions/_shared/exam.sh
fresh_ns hx-reset
fresh_dir /course/helm-100
learn_chart /course/helm-100/chart
node_sh <<'KUBEDRILL_SETUP'
helm install sandbox /course/helm-100/chart -n hx-reset --set replicas=3,message=experiment
KUBEDRILL_SETUP
