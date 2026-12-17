source /questions/_shared/learn.sh
fresh_ns drhem76
fresh_dir /course/drhem76
learn_chart /course/drhem76/chart
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; set -e; cd /course/drhem76
helm install app /course/drhem76/chart -n drhem76'
