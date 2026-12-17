source /questions/_shared/exam.sh
like "Both paths" ingress-38 ingress/apps '{.spec.rules[*].http.paths[*].path}' '^(/cart /search|/search /cart)$'
like "Both backends" ingress-38 ingress/apps '{.spec.rules[*].http.paths[*].backend.service.name}' '^(cart search|search cart)$'
