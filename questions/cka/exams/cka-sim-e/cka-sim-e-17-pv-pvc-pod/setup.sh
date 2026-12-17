source /questions/_shared/exam.sh
kubectl delete namespace e-reports --ignore-not-found --timeout=180s
kubectl delete pv e-reports-pv --ignore-not-found --timeout=60s
fresh_ns e-reports
