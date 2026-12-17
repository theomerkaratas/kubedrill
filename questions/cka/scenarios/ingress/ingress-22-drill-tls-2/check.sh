source /questions/_shared/learn.sh
check "TLS Secret is right" is drins22 ingress/login '{.spec.tls[0].secretName}' 'login-tls'
