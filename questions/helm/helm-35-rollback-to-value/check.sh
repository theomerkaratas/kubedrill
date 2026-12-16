has_chart() { helm list -n "$1" --filter "^$2\$" --deployed -o json | grep -q "\"chart\":\"$3\""; }
is_deployed() { helm list -n "$1" --filter "^$2\$" --deployed -q | grep -qx "$2"; }
value_is() { [ "$(kubectl -n "$1" get deployment "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }
uses_value() { helm get values "$2" -n "$1" -o json | grep -qF "$3"; }

check "The theme is green again" uses_value team-gecko homepage '"color":"green"'
live() { [ "$(kubectl -n team-gecko get configmap homepage-theme -o jsonpath='{.data.color}')" = green ]; }
check "The application uses the green theme" live
kept() { live && [ "$(helm history homepage -n team-gecko -o json | grep -o '"revision"' | wc -l)" -ge 6 ]; }
check "It was done with a rollback or upgrade of the existing Release" kept
