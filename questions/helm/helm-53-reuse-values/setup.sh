source /questions/_shared/learn.sh
fresh_ns hx53
fresh_dir /course/hx53
learn_chart /course/hx53/chart
on "$CONTROLPLANE" 'KUBECONFIG=/etc/kubernetes/admin.conf helm install app /course/hx53/chart -n hx53 --set message=keep-me'
