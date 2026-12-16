source /questions/_shared/learn.sh
fresh_ns hx55
fresh_dir /course/hx55
learn_chart /course/hx55/chart
on "$CONTROLPLANE" 'KUBECONFIG=/etc/kubernetes/admin.conf helm install app /course/hx55/chart -n hx55 --set message=from-release'
