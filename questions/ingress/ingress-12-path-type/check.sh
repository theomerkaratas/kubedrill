source /questions/_shared/learn.sh
check "pathType is Exact" is ig12 ingress/auth '{.spec.rules[0].http.paths[0].pathType}' 'Exact'
check "Path is still /login" is ig12 ingress/auth '{.spec.rules[0].http.paths[0].path}' '/login'
