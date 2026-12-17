has_chart() { helm list -n "$1" --filter "^$2\$" --deployed -o json | grep -q "\"chart\":\"$3\""; }
is_deployed() { helm list -n "$1" --filter "^$2\$" --deployed -q | grep -qx "$2"; }
value_is() { [ "$(kubectl -n "$1" get deployment "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }
uses_value() { helm get values "$2" -n "$1" -o json | grep -qF "$3"; }

want=$(helm search repo podinfo/podinfo --version '~6.6.0' -o json | grep -o '"version":"[^"]*"' | cut -d'"' -f4)
check "version.txt contains the newest 6.6.x chart version" on "$CONTROLPLANE" "[ -n '$want' ] && [ \"\$(tr -d '[:space:]' < /course/11/version.txt)\" = '$want' ]"
check "Release lyra-web is deployed in Namespace team-lyra" is_deployed team-lyra lyra-web
check "It uses the newest 6.6.x chart" has_chart team-lyra lyra-web "podinfo-$want"
