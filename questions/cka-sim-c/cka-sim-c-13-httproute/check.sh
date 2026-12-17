source /questions/_shared/learn.sh
rules() { kubectl -n project-docs get httproutes.gateway.networking.k8s.io docs-router -o jsonpath='{range .spec.rules[*]}{.matches[0].path.value}|{.matches[0].headers[0].value}|{.backendRefs[0].name}{"\n"}{end}'; }
rule() { local out; out=$(rules) && grep -qx -- "$1" <<<"$out"; }
check "Attached to Gateway docs-gateway" is project-docs httproutes.gateway.networking.k8s.io/docs-router '{.spec.parentRefs[0].name}' 'docs-gateway'
check "Host docs.example.test" is project-docs httproutes.gateway.networking.k8s.io/docs-router '{.spec.hostnames[0]}' 'docs.example.test'
check "/stable goes to stable" rule '/stable||stable'
check "/beta goes to beta" rule '/beta||beta'
check "/preview with x-channel: beta goes to beta" rule '/preview|beta|beta'
check "/preview otherwise goes to stable" rule '/preview||stable'
header() { kubectl -n project-docs get httproutes.gateway.networking.k8s.io docs-router -o jsonpath='{.spec.rules[*].matches[*].headers[*].name}' | grep -qix 'x-channel'; }
check "The header that is matched is x-channel" header
