has_chart() { helm list -n "$1" --filter "^$2\$" --deployed -o json | grep -q "\"chart\":\"$3\""; }
is_deployed() { helm list -n "$1" --filter "^$2\$" --deployed -q | grep -qx "$2"; }
value_is() { [ "$(kubectl -n "$1" get deployment "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }
uses_value() { helm get values "$2" -n "$1" -o json | grep -qF "$3"; }

check "The dependency is declared with condition cache.enabled" on "$CONTROLPLANE" 'grep -Eq "condition: *\"?cache.enabled" /course/15/webshop/Chart.yaml'
check "The dependency was downloaded into charts/" on "$CONTROLPLANE" 'test -s /course/15/webshop/charts/cache-0.2.0.tgz'
off() { on "$CONTROLPLANE" 'out=$(helm template t /course/15/webshop) && test -s /course/15/webshop/charts/cache-0.2.0.tgz && ! grep -q "name: t-cache" <<<"$out"'; }
check "The cache is off by default" off
check "Release webshop is deployed in Namespace webshop" is_deployed webshop webshop
check "Deployment webshop-cache exists" kubectl -n webshop get deployment webshop-cache
