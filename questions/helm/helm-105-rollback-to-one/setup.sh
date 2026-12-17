source /questions/_shared/exam.sh
fresh_ns helm-105
fresh_dir /course/helm/105
learn_chart /course/helm/105/chart
node_sh <<'SH'
helm install portal /course/helm/105/chart -n helm-105 --set message=v1
helm upgrade portal /course/helm/105/chart -n helm-105 --set message=v2
helm upgrade portal /course/helm/105/chart -n helm-105 --set message=v3
SH
