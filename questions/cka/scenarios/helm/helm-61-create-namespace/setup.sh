source /questions/_shared/learn.sh
fresh_ns hz61
fresh_dir /course/hz61
learn_chart /course/hz61/chart
kubectl delete namespace hz61-new --ignore-not-found --timeout=120s
