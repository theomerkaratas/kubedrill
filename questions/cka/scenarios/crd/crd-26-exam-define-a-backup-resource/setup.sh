source /questions/_shared/exam.sh
fresh_dir /course/crd-26
node_sh <<'KUBEDRILL_SETUP'
kubectl delete crd backups.lab.kubedrill.io --ignore-not-found --timeout=90s
KUBEDRILL_SETUP
