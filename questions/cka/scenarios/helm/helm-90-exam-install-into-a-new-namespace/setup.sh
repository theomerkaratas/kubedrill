source /questions/_shared/exam.sh
fresh_dir /course/helm-90
learn_chart /course/helm-90/chart
kubectl delete namespace hx-fresh --ignore-not-found --timeout=180s
