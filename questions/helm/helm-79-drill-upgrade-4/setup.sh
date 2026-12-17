source /questions/_shared/learn.sh
fresh_ns drhem79
fresh_dir /course/drhem79
learn_chart /course/drhem79/chart
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; set -e; cd /course/drhem79
helm install app /course/drhem79/chart -n drhem79'
