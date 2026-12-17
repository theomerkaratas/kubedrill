source /questions/_shared/learn.sh
fresh_ns hz65
fresh_dir /course/hz65
learn_chart /course/hz65/chart
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf
helm install app /course/hz65/chart -n hz65 '
