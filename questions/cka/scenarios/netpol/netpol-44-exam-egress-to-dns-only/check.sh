source /questions/_shared/exam.sh
eq "Applies to app=crunch" npx-jobs netpol/dns-only '{.spec.podSelector.matchLabels.app}' crunch
eq "Egress only" npx-jobs netpol/dns-only '{.spec.policyTypes}' '["Egress"]'
like "UDP and TCP" npx-jobs netpol/dns-only '{.spec.egress[*].ports[*].protocol}' '^(UDP TCP|TCP UDP)$'
like "Only port 53" npx-jobs netpol/dns-only '{.spec.egress[*].ports[*].port}' '^53 53$'
