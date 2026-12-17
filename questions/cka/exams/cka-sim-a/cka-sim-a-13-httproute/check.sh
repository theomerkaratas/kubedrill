source /questions/_shared/learn.sh
rules() { kubectl -n project-shop get httproutes.gateway.networking.k8s.io shop-router -o jsonpath='{range .spec.rules[*]}{.matches[0].path.value}|{.matches[0].headers[0].value}|{.backendRefs[0].name}{"\n"}{end}'; }
rule() { local out; out=$(rules) && grep -qx -- "$1" <<<"$out"; }
check "Attached to Gateway shop-gateway" is project-shop httproutes.gateway.networking.k8s.io/shop-router '{.spec.parentRefs[0].name}' 'shop-gateway'
check "Host shop.example.test" is project-shop httproutes.gateway.networking.k8s.io/shop-router '{.spec.hostnames[0]}' 'shop.example.test'
check "/web goes to web" rule '/web||web'
check "/app goes to app" rule '/app||app'
check "/start with x-client: tablet goes to app" rule '/start|tablet|app'
check "/start otherwise goes to web" rule '/start||web'
header() { kubectl -n project-shop get httproutes.gateway.networking.k8s.io shop-router -o jsonpath='{.spec.rules[*].matches[*].headers[*].name}' | grep -qix 'x-client'; }
check "The header that is matched is x-client" header
