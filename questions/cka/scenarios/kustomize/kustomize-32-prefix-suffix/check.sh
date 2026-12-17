is() { [ "$(kubectl -n "$1" get "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }

check "Deployment acme-mailbox-test exists" kubectl -n k-mailbox get deployment acme-mailbox-test
check "Service acme-mailbox-test exists" kubectl -n k-mailbox get service acme-mailbox-test
