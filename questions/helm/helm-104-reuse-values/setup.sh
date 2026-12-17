source /questions/_shared/exam.sh
fresh_ns helm-104
fresh_dir /course/helm/104
learn_chart /course/helm/104/chart
node_sh <<'SH'
helm install shop /course/helm/104/chart -n helm-104 --set message=summer-sale
SH
