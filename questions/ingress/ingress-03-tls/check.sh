source /questions/_shared/learn.sh
check "TLS uses Secret secure-tls" is ig03 ingress/secure '{.spec.tls[0].secretName}' secure-tls
check "TLS applies to secure.example.com" is ig03 ingress/secure '{.spec.tls[0].hosts[0]}' secure.example.com
check "The routing rule is still there" is ig03 ingress/secure '{.spec.rules[0].http.paths[0].backend.service.name}' web
