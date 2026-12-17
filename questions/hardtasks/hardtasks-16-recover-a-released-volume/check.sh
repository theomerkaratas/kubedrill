source /questions/_shared/constraint.sh
soon "invoices is Bound to invoices-pv" '[ "$(kubectl -n hard-recover get pvc invoices -o jsonpath="{.status.phase} {.spec.volumeName}")" = "Bound invoices-pv" ]'
soon "auditor can read the old data" 'kubectl -n hard-recover exec auditor -- cat /data/2026-11.csv | grep -q "id,total"'
frozen "invoices-pv is still the same volume" h16 pv/invoices-pv default '{.metadata.uid} {.spec.hostPath}'
