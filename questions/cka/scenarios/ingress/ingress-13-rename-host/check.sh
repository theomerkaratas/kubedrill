source /questions/_shared/learn.sh
check "Host is www.example.io" is ig13 ingress/site '{.spec.rules[0].host}' 'www.example.io'
