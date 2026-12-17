source /questions/_shared/exam.sh
fresh_ns helm-102
fresh_dir /course/helm/102
learn_chart /course/helm/102/chart
node_sh <<'SH'
helm install legacy /course/helm/102/chart -n helm-102 --set message=left-behind
SH
