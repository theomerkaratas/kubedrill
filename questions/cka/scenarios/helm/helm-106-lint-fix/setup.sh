source /questions/_shared/exam.sh
fresh_ns helm-106
fresh_dir /course/helm/106
learn_chart /course/helm/106/chart
on "$CONTROLPLANE" "sed -i '/^version:/d' /course/helm/106/chart/Chart.yaml"
