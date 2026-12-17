source /questions/_shared/exam.sh
eq "Selects all Pods" npx-vault netpol/lockdown '{.spec.podSelector}' '{}'
eq "Only restricts Ingress" npx-vault netpol/lockdown '{.spec.policyTypes}' '["Ingress"]'
eq "Has no allow rules" npx-vault netpol/lockdown '{.spec.ingress}' ''
