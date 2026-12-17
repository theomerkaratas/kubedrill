source /questions/_shared/volumes.sh
gone() { kubectl get namespace vol-archive && ! kubectl -n vol-archive get "$1"; }
kept() { kubectl get pv -o jsonpath="{range .items[?(@.spec.claimRef.namespace=='vol-archive')]}{.spec.claimRef.name} {.spec.persistentVolumeReclaimPolicy} {.status.phase}{'\n'}{end}" | grep -qx 'invoices Retain Released'; }
check "Pod exporter has been deleted" gone pod/exporter
check "PVC invoices has been deleted" gone pvc/invoices
check "The PersistentVolume still exists, with policy Retain, in phase Released" kept
