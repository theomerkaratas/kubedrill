source /questions/_shared/learn.sh
fresh_ns hz57
fresh_dir /course/hz57
learn_chart /course/hz57/chart
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf
helm install app /course/hz57/chart -n hz57 --set replicas=2'
