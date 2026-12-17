source /questions/_shared/exam.sh
eq "Namespace finance" netpol-56 netpol/billing '{.spec.ingress[0].from[0].namespaceSelector.matchLabels.kubernetes\.io/metadata\.name}' finance
eq "AND role=cashier" netpol-56 netpol/billing '{.spec.ingress[0].from[0].podSelector.matchLabels.role}' cashier
eq "Only one from item" netpol-56 netpol/billing '{.spec.ingress[0].from[1]}' ''
