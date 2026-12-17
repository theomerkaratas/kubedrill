source /questions/_shared/exam.sh
eq "CIDR" npx-scan netpol/external-only '{.spec.egress[0].to[0].ipBlock.cidr}' 0.0.0.0/0
eq "Exception" npx-scan netpol/external-only '{.spec.egress[0].to[0].ipBlock.except[0]}' 10.0.0.0/8
eq "Applies to app=scanner" npx-scan netpol/external-only '{.spec.podSelector.matchLabels.app}' scanner
