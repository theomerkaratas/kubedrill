has_chart() { helm list -n "$1" --filter "^$2\$" --deployed -o json | grep -q "\"chart\":\"$3\""; }
is_deployed() { helm list -n "$1" --filter "^$2\$" --deployed -q | grep -qx "$2"; }
value_is() { [ "$(kubectl -n "$1" get deployment "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }
uses_value() { helm get values "$2" -n "$1" -o json | grep -qF "$3"; }

check "/course/5/release.txt names the vulnerable Release" on "$CONTROLPLANE" '[ "$(tr -d "[:space:]" < /course/5/release.txt)" = payments-test/invoice-preview ]'
gone() { local out; out=$(helm list -n payments-test --deployed -q) && ! grep -qx invoice-preview <<<"$out"; }
check "The vulnerable Release is uninstalled" gone
safe() { gone && is_deployed payments invoice && is_deployed search indexer; }
check "It was removed and the other Releases are untouched" safe
