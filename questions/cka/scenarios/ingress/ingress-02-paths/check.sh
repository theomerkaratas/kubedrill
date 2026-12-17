source /questions/_shared/learn.sh
t() { kubectl -n ig02 get ingress app -o jsonpath='{range .spec.rules[*].http.paths[*]}{.path} {.pathType} {.backend.service.name}:{.backend.service.port.number}{"\n"}{end}' | grep -qx "$1"; }
check "/api is a Prefix route to api:8080" t "/api Prefix api:8080"
check "/health is an Exact route to status:80" t "/health Exact status:80"
