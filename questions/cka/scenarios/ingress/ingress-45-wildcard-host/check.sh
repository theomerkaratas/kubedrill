source /questions/_shared/exam.sh
eq "Wildcard host" ingress-45 ingress/tenants '{.spec.rules[0].host}' '*.tenants.kubedrill.local'
