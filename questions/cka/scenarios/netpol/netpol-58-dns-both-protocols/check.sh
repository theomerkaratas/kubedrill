source /questions/_shared/exam.sh
like "UDP and TCP" netpol-58 netpol/dns-only '{.spec.egress[0].ports[*].protocol}' '^(UDP TCP|TCP UDP)$'
eq "Port 53 twice" netpol-58 netpol/dns-only '{.spec.egress[0].ports[*].port}' '53 53'
