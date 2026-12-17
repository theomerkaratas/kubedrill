is() { [ "$(kubectl -n "$1" get "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }

check "The Deployment has contact: sre-team" is k-search-ui deployment/search-ui '{.metadata.annotations.contact}' sre-team
check "The Deployment has tier: gold" is k-search-ui deployment/search-ui '{.metadata.annotations.tier}' gold
check "The Service has contact: sre-team" is k-search-ui service/search-ui '{.metadata.annotations.contact}' sre-team
check "The Service has tier: gold" is k-search-ui service/search-ui '{.metadata.annotations.tier}' gold
