source /questions/_shared/exam.sh
eq "It requests 55Mi" i-pear pvc/pear-claim '{.spec.resources.requests.storage}' 55Mi
eq "StorageClass is i-manual" i-pear pvc/pear-claim '{.spec.storageClassName}' i-manual
soon "It is bound to i-pear-pv" '[ "$(kubectl -n i-pear get pvc pear-claim -o jsonpath="{.status.phase} {.spec.volumeName}")" = "Bound i-pear-pv" ]'
