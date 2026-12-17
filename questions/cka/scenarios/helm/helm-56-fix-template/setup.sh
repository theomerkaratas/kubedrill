source /questions/_shared/learn.sh
fresh_ns hz56
fresh_dir /course/hz56
learn_chart /course/hz56/chart
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf
sed -i "s/| quote/| quoet/" /course/hz56/chart/templates/configmap.yaml'
