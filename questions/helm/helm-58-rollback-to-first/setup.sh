source /questions/_shared/learn.sh
fresh_ns hz58
fresh_dir /course/hz58
learn_chart /course/hz58/chart
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf
helm install app /course/hz58/chart -n hz58 --set message=first'
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf
for m in second third fourth; do helm upgrade app /course/hz58/chart -n hz58 --set message=$m; done'
