source /questions/_shared/learn.sh
fresh_ns drhem78
fresh_dir /course/drhem78
learn_chart /course/drhem78/chart
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; set -e; cd /course/drhem78
helm install app /course/drhem78/chart -n drhem78'
