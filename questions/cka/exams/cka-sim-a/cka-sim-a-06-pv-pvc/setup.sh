source /questions/_shared/learn.sh
fresh_ns project-atlas-db
kubectl delete pv atlas-data-pv --ignore-not-found --timeout=60s
