source /questions/_shared/exam.sh
eq "deny-all is for Ingress" hardtasks-30 netpol/deny-all '{.spec.policyTypes[0]}' Ingress
eq "deny-all has no allow rules" hardtasks-30 netpol/deny-all '{.spec.ingress}' ''
eq "allow-api targets role=api" hardtasks-30 netpol/allow-api '{.spec.podSelector.matchLabels.role}' api
eq "from role=web" hardtasks-30 netpol/allow-api '{.spec.ingress[0].from[0].podSelector.matchLabels.role}' web
eq "on 8080" hardtasks-30 netpol/allow-api '{.spec.ingress[0].ports[0].port}' 8080
