source /questions/_shared/learn.sh
check "TLS Secret is right" is drins21 ingress/pay '{.spec.tls[0].secretName}' 'pay-tls'
