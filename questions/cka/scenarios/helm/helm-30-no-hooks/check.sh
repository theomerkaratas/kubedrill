has_chart() { helm list -n "$1" --filter "^$2\$" --deployed -o json | grep -q "\"chart\":\"$3\""; }
is_deployed() { helm list -n "$1" --filter "^$2\$" --deployed -q | grep -qx "$2"; }
value_is() { [ "$(kubectl -n "$1" get deployment "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }
uses_value() { helm get values "$2" -n "$1" -o json | grep -qF "$3"; }

check "The Deployment has 3 replicas" value_is team-aquila checkout '{.spec.replicas}' 3
check "Release checkout is deployed" uses_value team-aquila checkout '"replicaCount":3'
intact() { is_deployed team-aquila checkout && uses_value team-aquila checkout '"replicaCount":3' && on "$CONTROLPLANE" 'grep -q "helm.sh/hook: pre-upgrade" /course/30/chart/templates/migrate.yaml && grep -q "exit 1" /course/30/chart/templates/migrate.yaml'; }
check "The chart was not modified" intact
