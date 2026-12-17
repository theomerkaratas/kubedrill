source /questions/_shared/learn.sh
fresh_ns hz59
fresh_dir /course/hz59
learn_chart /course/hz59/chart
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf
helm install app /course/hz59/chart -n hz59 --set message=alpha'
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf
for m in beta gamma; do helm upgrade app /course/hz59/chart -n hz59 --set message=$m; done'
