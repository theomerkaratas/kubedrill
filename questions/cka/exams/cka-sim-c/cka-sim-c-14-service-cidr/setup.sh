source /questions/_shared/learn.sh
fresh_ns project-crane
kubectl delete servicecidr extra-range --ignore-not-found --timeout=60s
