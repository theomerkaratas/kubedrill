source /questions/_shared/learn.sh
gone() { kubectl get crd backups.cr09.example.com && [ -z "$(kubectl -n cr09 get backups.cr09.example.com stuck --ignore-not-found -o name)" ]; }
check "Backup stuck is gone, and the CRD is still there" gone
