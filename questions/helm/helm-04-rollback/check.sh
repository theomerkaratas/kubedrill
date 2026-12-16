has_chart() { helm list -n "$1" --filter "^$2\$" --deployed -o json | grep -q "\"chart\":\"$3\""; }
is_deployed() { helm list -n "$1" --filter "^$2\$" --deployed -q | grep -qx "$2"; }
value_is() { [ "$(kubectl -n "$1" get deployment "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }
uses_value() { helm get values "$2" -n "$1" -o json | grep -qF "$3"; }

check "Release vega-api is deployed" is_deployed team-vega vega-api
rolled() { [ "$(helm history vega-api -n team-vega -o json | grep -o '"revision"' | wc -l)" -ge 4 ]; }
check "A rollback was performed (new revision in the history)" rolled
check "The values of the last working revision are active (ui.message = vega v2)" uses_value team-vega vega-api '"message":"vega v2"'
check "All Pods of the Release are running" kubectl -n team-vega rollout status deployment/vega-api-podinfo --timeout=60s
