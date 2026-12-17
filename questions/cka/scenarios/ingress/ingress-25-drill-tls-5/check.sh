source /questions/_shared/learn.sh
check "TLS Secret is right" is drins25 ingress/mail '{.spec.tls[0].secretName}' 'mail-tls'
