source /questions/_shared/exam.sh
N=netpol/vault-web-policy
eq "It applies to vault-web" j-vault $N '{.spec.podSelector.matchLabels.app}' vault-web
like "Port 80 is allowed" j-vault $N '{.spec.ingress[*].ports[*].port}' '^80$'
eq "One source only" j-vault $N '{.spec.ingress[*].from[*].podSelector.matchLabels.role}' auditor
eq "Restricted to Namespace j-office, in the same from item" j-vault $N '{.spec.ingress[0].from[0].namespaceSelector.matchLabels.kubernetes\.io/metadata\.name}' j-office
