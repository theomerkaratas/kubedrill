source /questions/_shared/exam.sh
eq "Host" ingress-36 ingress/blog '{.spec.rules[0].host}' blog.kubedrill.local
eq "Backend" ingress-36 ingress/blog '{.spec.rules[0].http.paths[0].backend.service.name}' blog
