source /questions/_shared/learn.sh
fresh_ns hx51
fresh_dir /course/hx51
learn_chart /course/hx51/chart
on "$CONTROLPLANE" 'KUBECONFIG=/etc/kubernetes/admin.conf helm install app /course/hx51/chart -n hx51 --set message=bonjour'
