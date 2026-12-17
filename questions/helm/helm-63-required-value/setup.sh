source /questions/_shared/learn.sh
fresh_ns hz63
fresh_dir /course/hz63
learn_chart /course/hz63/chart
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf
echo "  owner: {{ required \"owner is required\" .Values.owner }}" >> /course/hz63/chart/templates/configmap.yaml'
