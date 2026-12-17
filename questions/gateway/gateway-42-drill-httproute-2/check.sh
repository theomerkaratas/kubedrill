source /questions/_shared/learn.sh
check "Path is /blog" is drgay42 httproutes.gateway.networking.k8s.io/blog '{.spec.rules[0].matches[0].path.value}' '/blog'
check "Backend is blog-svc" is drgay42 httproutes.gateway.networking.k8s.io/blog '{.spec.rules[0].backendRefs[0].name}' 'blog-svc'
