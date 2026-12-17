source /questions/_shared/learn.sh
fresh_ns hz64
fresh_dir /course/hz64
learn_chart /course/hz64/chart
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf
printf "message: production\nreplicas: 7\n" > /course/hz64/prod.yaml'
