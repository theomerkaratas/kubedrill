source /questions/_shared/learn.sh
fresh_ns hz67
fresh_dir /course/hz67
fresh_ns hz67-attic
learn_chart /course/hz67/chart
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf
helm install app /course/hz67/chart -n hz67 '
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf
helm install forgotten /course/hz67/chart -n hz67-attic'
