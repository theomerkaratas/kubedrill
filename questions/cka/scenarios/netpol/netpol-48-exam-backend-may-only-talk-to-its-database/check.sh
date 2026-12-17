source /questions/_shared/exam.sh
like "Database rule" npx-shop netpol/backend-egress '{.spec.egress[?(@.ports[0].port==5432)].to[0].podSelector.matchLabels.app}' '^db$'
like "DNS rule" npx-shop netpol/backend-egress '{.spec.egress[*].ports[*].port}' '(^| )53( |$)'
eq "Applies to app=backend" npx-shop netpol/backend-egress '{.spec.podSelector.matchLabels.app}' backend
