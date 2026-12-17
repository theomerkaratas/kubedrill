source /questions/_shared/learn.sh
rules() { kubectl -n project-media get httproutes.gateway.networking.k8s.io media-router -o jsonpath='{range .spec.rules[*]}{.matches[0].path.value}|{.matches[0].headers[0].value}|{.backendRefs[0].name}{"\n"}{end}'; }
rule() { local out; out=$(rules) && grep -qx -- "$1" <<<"$out"; }
check "Attached to Gateway media-gateway" is project-media httproutes.gateway.networking.k8s.io/media-router '{.spec.parentRefs[0].name}' 'media-gateway'
check "Host media.example.test" is project-media httproutes.gateway.networking.k8s.io/media-router '{.spec.hostnames[0]}' 'media.example.test'
check "/video goes to video" rule '/video||video'
check "/audio goes to audio" rule '/audio||audio'
check "/play with x-format: audio goes to audio" rule '/play|audio|audio'
check "/play otherwise goes to video" rule '/play||video'
header() { kubectl -n project-media get httproutes.gateway.networking.k8s.io media-router -o jsonpath='{.spec.rules[*].matches[*].headers[*].name}' | grep -qix 'x-format'; }
check "The header that is matched is x-format" header
