source /questions/_shared/netpol.sh
uses() { kubectl -n np-scan get networkpolicy crawler-egress -o jsonpath='{.spec.egress[*].to[*].ipBlock.except[*]}' | grep -q /32; }
check "NetworkPolicy crawler-egress exists" exists np-scan crawler-egress
check "The policy uses ipBlock with a /32 exception" uses
check "crawler can reach site on port 80" allowed np-scan/crawler np-scan/site 80
check "crawler cannot reach the protected address" blocked np-scan/crawler np-scan/secrets 80
check "Other Pods are not restricted" allowed np-scan/site np-scan/secrets 80
