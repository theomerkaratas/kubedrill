source /questions/_shared/learn.sh
fresh_ns hz70
fresh_dir /course/hz70
learn_chart /course/hz70/chart
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf
sed -i "s/^version:.*/version: 0.3.2/" /course/hz70/chart/Chart.yaml
helm install app /course/hz70/chart -n hz70
helm upgrade app /course/hz70/chart -n hz70 --set message=b
helm upgrade app /course/hz70/chart -n hz70 --set message=c'
