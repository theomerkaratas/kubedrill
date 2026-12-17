source /questions/_shared/exam.sh
run "The FQDN is right" '[ "$(xargs < /course/services/38/fqdn.txt)" = ledger.services-38.svc.cluster.local ]'
