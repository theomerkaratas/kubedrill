source /questions/_shared/learn.sh
saved() { on "$CONTROLPLANE" 'grep -q "name: keep-me" /course/cr10/backups.yaml'; }
check "backups.yaml contains the objects" saved
gone() { [ -z "$(kubectl get crd backups.cr10.example.com --ignore-not-found -o name)" ]; }
check "The CRD is deleted" gone
