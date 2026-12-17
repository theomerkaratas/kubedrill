source /questions/_shared/exam.sh
fresh_ns hx-ops
fresh_dir /course/helm-95
learn_chart /course/helm-95/chart
node_sh <<'KUBEDRILL_SETUP'
helm install alerts /course/helm-95/chart -n hx-ops 
helm install reports /course/helm-95/chart -n hx-ops 
helm upgrade reports /course/helm-95/chart -n hx-ops --set image.tag=never-exists --wait --timeout 8s || true
KUBEDRILL_SETUP
