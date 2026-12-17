source /questions/_shared/exam.sh
fresh_ns hx-audit
fresh_dir /course/helm-85
learn_chart /course/helm-85/chart
node_sh <<'KUBEDRILL_SETUP'
helm install billing /course/helm-85/chart -n hx-audit 
helm upgrade billing /course/helm-85/chart -n hx-audit --set message=invoice-v2
KUBEDRILL_SETUP
