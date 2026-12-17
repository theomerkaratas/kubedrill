source /questions/_shared/exam.sh
fresh_ns hx-drift
fresh_dir /course/helm-98
learn_chart /course/helm-98/chart
node_sh <<'KUBEDRILL_SETUP'
helm install frontend /course/helm-98/chart -n hx-drift 
kubectl -n hx-drift delete service frontend-hello
KUBEDRILL_SETUP
