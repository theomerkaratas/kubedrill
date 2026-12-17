source /questions/_shared/learn.sh
fresh_ns hx54
fresh_dir /course/hx54
learn_chart /course/hx54/chart
on "$CONTROLPLANE" 'KUBECONFIG=/etc/kubernetes/admin.conf helm install app /course/hx54/chart -n hx54 --set message=bye'
