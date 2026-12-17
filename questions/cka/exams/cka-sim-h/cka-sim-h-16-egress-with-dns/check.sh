source /questions/_shared/exam.sh
N=netpol/billing-egress
eq "It selects app=billing" h-egress $N '{.spec.podSelector.matchLabels.app}' billing
like "It is an Egress policy" h-egress $N '{.spec.policyTypes[*]}' Egress
like "The database is allowed" h-egress $N '{.spec.egress[*].to[*].podSelector.matchLabels.app}' '^ledger-db$'
like "Port 5432 is allowed" h-egress $N '{.spec.egress[*].ports[*].port}' '(^| )5432( |$)'
like "UDP is allowed for DNS" h-egress $N '{.spec.egress[*].ports[*].protocol}' UDP
run "Nothing else is opened" '[ "$(kubectl -n h-egress get netpol billing-egress -o jsonpath="{.spec.egress[*].ports[*].port}" | tr " " "
" | sort -u | tr "
" " ")" = "53 5432 " ]'
