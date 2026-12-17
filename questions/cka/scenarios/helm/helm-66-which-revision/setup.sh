source /questions/_shared/learn.sh
fresh_ns hz66
fresh_dir /course/hz66
learn_chart /course/hz66/chart
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf
helm install app /course/hz66/chart -n hz66 '
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf
helm upgrade app /course/hz66/chart -n hz66 --set message=two
helm upgrade app /course/hz66/chart -n hz66 --set message=three --set image.tag=does-not-exist
helm upgrade app /course/hz66/chart -n hz66 --set message=four --set image.tag=does-not-exist
helm upgrade app /course/hz66/chart -n hz66 --set message=five --set image.tag=does-not-exist'
