source /questions/_shared/learn.sh
fresh_ns project-nova-db
kubectl delete pv reports-pv --ignore-not-found --timeout=60s
