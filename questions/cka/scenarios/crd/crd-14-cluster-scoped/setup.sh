source /questions/_shared/learn.sh
fresh_ns cr14
fresh_dir /course/cr14
kubectl delete crd reports.cr14.example.com --ignore-not-found --timeout=60s
