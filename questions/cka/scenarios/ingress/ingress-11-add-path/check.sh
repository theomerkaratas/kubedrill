source /questions/_shared/learn.sh
t() { kubectl -n ig11 get ingress shop -o jsonpath='{range .spec.rules[0].http.paths[*]}{.path} {.backend.service.name}{"\n"}{end}' | grep -qx "$1"; }
check "/ still goes to web" t "/ web"
check "/api goes to api" t "/api api"
