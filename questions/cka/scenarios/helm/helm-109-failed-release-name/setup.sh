source /questions/_shared/exam.sh
fresh_ns helm-109
fresh_dir /course/helm/109
learn_chart /course/helm/109/chart
node_sh <<'SH'
for r in alpha bravo kilo; do helm install $r /course/helm/109/chart -n helm-109; done
SH
