source /questions/_shared/exam.sh
fresh_ns hx-a
fresh_ns hx-b
fresh_dir /course/helm-89
learn_chart /course/helm-89/chart
node_sh <<'KUBEDRILL_SETUP'
helm install status-ui /course/helm-89/chart -n hx-a 
helm install metrics-ui /course/helm-89/chart -n hx-b --set image.tag=1.25-alpine,message=dashboards
KUBEDRILL_SETUP
