source /questions/_shared/learn.sh
check "TLS Secret is right" is drins23 ingress/admin '{.spec.tls[0].secretName}' 'admin-tls'
