source /questions/_shared/learn.sh
fresh_ns drhem80
fresh_dir /course/drhem80
learn_chart /course/drhem80/chart
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; set -e; cd /course/drhem80
helm install app /course/drhem80/chart -n drhem80'
