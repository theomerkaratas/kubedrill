source /questions/_shared/exam.sh
eq "The Pod is labelled" netpol-57 pod/suspect '{.metadata.labels.quarantine}' true
eq "Both directions" netpol-57 netpol/quarantine '{.spec.policyTypes[*]}' 'Ingress Egress'
eq "No ingress rules" netpol-57 netpol/quarantine '{.spec.ingress}' ''
eq "No egress rules" netpol-57 netpol/quarantine '{.spec.egress}' ''
