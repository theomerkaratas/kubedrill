source /questions/_shared/learn.sh
check "Host is right" is drins18 ingress/blog '{.spec.rules[0].host}' 'blog.example.com'
check "Port is 3000" is drins18 ingress/blog '{.spec.rules[0].http.paths[0].backend.service.port.number}' '3000'
