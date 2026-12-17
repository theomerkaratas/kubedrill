source /questions/_shared/learn.sh
check "UDP 53 is allowed" is np12 networkpolicy/dns-only '{.spec.egress[0].ports[?(@.protocol=="UDP")].port}' '53'
check "TCP 53 is allowed" is np12 networkpolicy/dns-only '{.spec.egress[0].ports[?(@.protocol=="TCP")].port}' '53'
