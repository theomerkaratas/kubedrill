has_chart() { helm list -n "$1" --filter "^$2\$" --deployed -o json | grep -q "\"chart\":\"$3\""; }
is_deployed() { helm list -n "$1" --filter "^$2\$" --deployed -q | grep -qx "$2"; }
value_is() { [ "$(kubectl -n "$1" get deployment "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }
uses_value() { helm get values "$2" -n "$1" -o json | grep -qF "$3"; }

check "status.txt contains the status the Release was stuck in" on "$CONTROLPLANE" '[ "$(tr -d "[:space:]" < /course/12/status.txt)" = pending-upgrade ]'
check "Release draco-api is deployed again, with chart 6.7.0" has_chart team-draco draco-api podinfo-6.7.0
check "logLevel=warn is set through Helm" uses_value team-draco draco-api '"logLevel":"warn"'
healthy() { is_deployed team-draco draco-api && value_is team-draco draco-api-podinfo '{.spec.template.spec.containers[0].image}' ghcr.io/stefanprodan/podinfo:6.7.0 && kubectl -n team-draco rollout status deployment/draco-api-podinfo --timeout=60s; }
check "The application runs the working image" healthy
