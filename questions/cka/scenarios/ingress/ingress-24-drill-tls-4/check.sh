source /questions/_shared/learn.sh
check "TLS Secret is right" is drins24 ingress/portal '{.spec.tls[0].secretName}' 'portal-tls'
