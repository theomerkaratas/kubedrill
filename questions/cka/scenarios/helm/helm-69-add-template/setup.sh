source /questions/_shared/learn.sh
fresh_ns hz69
fresh_dir /course/hz69
learn_chart /course/hz69/chart
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf
helm install app /course/hz69/chart -n hz69 '
