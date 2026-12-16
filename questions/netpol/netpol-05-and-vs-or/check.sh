source /questions/_shared/netpol.sh
check "NetworkPolicy vault-access exists" exists np-vault vault-access
check "auditor in np-ops can reach vault" allowed np-ops/auditor np-vault/vault 80
check "intern in np-ops cannot reach vault" blocked np-ops/intern np-vault/vault 80
check "A Pod labelled role=auditor in np-vault cannot reach vault" blocked np-vault/local-auditor np-vault/vault 80
check "The default-deny-ingress policy is still in place" exists np-vault default-deny-ingress
