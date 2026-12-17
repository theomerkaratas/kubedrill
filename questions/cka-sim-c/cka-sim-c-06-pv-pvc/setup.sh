source /questions/_shared/learn.sh
fresh_ns project-echo-db
kubectl delete pv uploads-pv --ignore-not-found --timeout=60s
