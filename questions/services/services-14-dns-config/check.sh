source /questions/_shared/learn.sh
check "dnsPolicy is None" is sv14 pod/app '{.spec.dnsPolicy}' 'None'
check "The nameserver is 9.9.9.9" is sv14 pod/app '{.spec.dnsConfig.nameservers[0]}' '9.9.9.9'
