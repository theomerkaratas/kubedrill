has_chart() { helm list -n "$1" --filter "^$2\$" --deployed -o json | grep -q "\"chart\":\"$3\""; }
is_deployed() { helm list -n "$1" --filter "^$2\$" --deployed -q | grep -qx "$2"; }
value_is() { [ "$(kubectl -n "$1" get deployment "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }
uses_value() { helm get values "$2" -n "$1" -o json | grep -qF "$3"; }

check "deploy.sh uses helm upgrade --install" on "$CONTROLPLANE" 'f=/course/25/deploy.sh; grep -q "helm" $f && grep -q "upgrade" $f && grep -Eq -- "(--install|(^| )-i( |$))" $f'
check "Release reports is deployed in Namespace team-pavo" is_deployed team-pavo reports
twice() { is_deployed team-pavo reports && [ "$(helm history reports -n team-pavo -o json | grep -o '"revision"' | wc -l)" -ge 2 ]; }
check "The command was run twice (at least 2 revisions)" twice
