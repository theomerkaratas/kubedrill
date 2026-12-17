has_chart() { helm list -n "$1" --filter "^$2\$" --deployed -o json | grep -q "\"chart\":\"$3\""; }
is_deployed() { helm list -n "$1" --filter "^$2\$" --deployed -q | grep -qx "$2"; }
value_is() { [ "$(kubectl -n "$1" get deployment "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }
uses_value() { helm get values "$2" -n "$1" -o json | grep -qF "$3"; }

none() { local out; out=$(helm list -n lab36 -a -q) && ! grep -q '^tmp-' <<<"$out"; }
check "No Release starting with tmp- is left" none
a() { none && is_deployed lab36 frontend; }
check "Release frontend still exists" a
b() { none && is_deployed lab36 api-tmp-proxy; }
check "Release api-tmp-proxy still exists" b
