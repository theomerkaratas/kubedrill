source /questions/_shared/exam.sh
eq "policy-c is applied" npx-back netpol/policy-c '{.spec.ingress[0].ports[0].port}' 80
gone "policy-a is not applied" npx-back netpol/policy-a
gone "policy-b is not applied" npx-back netpol/policy-b
gone "policy-d is not applied" npx-back netpol/policy-d
eq "default-deny is still there" npx-back netpol/default-deny '{.metadata.name}' default-deny
