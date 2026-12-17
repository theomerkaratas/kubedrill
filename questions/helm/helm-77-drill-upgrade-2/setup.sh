source /questions/_shared/learn.sh
fresh_ns drhem77
fresh_dir /course/drhem77
learn_chart /course/drhem77/chart
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; set -e; cd /course/drhem77
helm install app /course/drhem77/chart -n drhem77'
