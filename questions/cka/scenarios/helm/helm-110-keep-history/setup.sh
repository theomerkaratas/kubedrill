source /questions/_shared/exam.sh
fresh_ns helm-110
fresh_dir /course/helm/110
learn_chart /course/helm/110/chart
node_sh <<'SH'
helm install trial /course/helm/110/chart -n helm-110
SH
