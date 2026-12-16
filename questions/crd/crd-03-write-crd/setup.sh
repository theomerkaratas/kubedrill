source /questions/_shared/learn.sh
fresh_ns cr03
fresh_dir /course/cr03
kubectl delete crd backups.cr03.example.com --ignore-not-found --timeout=60s
