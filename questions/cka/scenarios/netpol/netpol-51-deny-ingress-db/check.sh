source /questions/_shared/exam.sh
eq "Selects app=db" netpol-51 netpol/db-closed '{.spec.podSelector.matchLabels.app}' db
eq "Type Ingress" netpol-51 netpol/db-closed '{.spec.policyTypes[0]}' Ingress
eq "No allow rule" netpol-51 netpol/db-closed '{.spec.ingress}' ''
