has_chart() { helm list -n "$1" --filter "^$2\$" --deployed -o json | grep -q "\"chart\":\"$3\""; }
is_deployed() { helm list -n "$1" --filter "^$2\$" --deployed -q | grep -qx "$2"; }
value_is() { [ "$(kubectl -n "$1" get deployment "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }
uses_value() { helm get values "$2" -n "$1" -o json | grep -qF "$3"; }

check "Release atlas-ui is deployed, with chart 6.7.1" has_chart team-atlas atlas-ui podinfo-6.7.1
check "The values from before the uninstall are back (ui.message = atlas v2)" uses_value team-atlas atlas-ui '"message":"atlas v2"'
check "It runs 2 replicas again" value_is team-atlas atlas-ui-podinfo '{.spec.replicas}' 2
kept() { is_deployed team-atlas atlas-ui && [ "$(helm history atlas-ui -n team-atlas -o json | grep -o '"revision"' | wc -l)" -ge 3 ]; }
check "The history was kept" kept
