has_chart() { helm list -n "$1" --filter "^$2\$" --deployed -o json | grep -q "\"chart\":\"$3\""; }
is_deployed() { helm list -n "$1" --filter "^$2\$" --deployed -q | grep -qx "$2"; }
value_is() { [ "$(kubectl -n "$1" get deployment "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }
uses_value() { helm get values "$2" -n "$1" -o json | grep -qF "$3"; }

check "Release catalog is deployed in production with chart 6.7.0" has_chart production catalog podinfo-6.7.0
check "Production has 3 replicas" value_is production catalog-podinfo '{.spec.replicas}' 3
check "Production has the same ui.message" uses_value production catalog '"message":"Catalog 2026"'
check "Production has the same ui.color" uses_value production catalog '"color":"#118844"'
check "Production has the same logLevel" uses_value production catalog '"logLevel":"warn"'
same() {
  is_deployed production catalog &&
  [ "$(helm history catalog -n staging -o json | grep -o '"revision"' | wc -l)" = 1 ] &&
  uses_value staging catalog '"replicaCount":1'
}
check "Staging was not changed" same
