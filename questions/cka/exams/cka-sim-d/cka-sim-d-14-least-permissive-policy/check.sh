source /questions/_shared/exam.sh
run "The default deny is still there" 'kubectl -n d-shop get netpol default-deny'
eq "The least permissive policy is applied" d-shop netpol/allow-backend-b '{.spec.ingress[0].from[0].podSelector.matchLabels.app}' frontend
gone "Proposal 1 is not applied" d-shop netpol/allow-backend-a
gone "Proposal 3 is not applied" d-shop netpol/allow-backend-c
