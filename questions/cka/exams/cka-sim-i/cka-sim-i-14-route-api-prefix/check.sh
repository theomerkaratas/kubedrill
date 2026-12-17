source /questions/_shared/exam.sh
R=httproutes.gateway.networking.k8s.io/shopfront-route
M='{.spec.rules[?(/course/sim-i/14.matches[0].path.value=="/api")]'
eq "/api is a path prefix" i-shopfront $R "$M.matches[0].path.type}" PathPrefix
eq "/api goes to orders-svc" i-shopfront $R "$M.backendRefs[0].name}" orders-svc
eq "on port 8080" i-shopfront $R "$M.backendRefs[0].port}" 8080
like "Other traffic still goes to pages-svc" i-shopfront $R '{.spec.rules[*].backendRefs[*].name}' pages-svc
