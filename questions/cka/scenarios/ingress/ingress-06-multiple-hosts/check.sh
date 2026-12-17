source /questions/_shared/learn.sh
t() { kubectl -n ig06 get ingress sites -o jsonpath='{range .spec.rules[*]}{.host} {.http.paths[0].backend.service.name}{"\n"}{end}' | grep -qx "$1"; }
check "shop.example.com goes to shop" t "shop.example.com shop"
check "blog.example.com goes to blog" t "blog.example.com blog"
