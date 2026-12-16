has_chart() { helm list -n "$1" --filter "^$2\$" --deployed -o json | grep -q "\"chart\":\"$3\""; }
is_deployed() { helm list -n "$1" --filter "^$2\$" --deployed -q | grep -qx "$2"; }
value_is() { [ "$(kubectl -n "$1" get deployment "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }
uses_value() { helm get values "$2" -n "$1" -o json | grep -qF "$3"; }

want=$(helm search repo podinfo/podinfo --version '~6.7.0' -o json | grep -o '"version":"[^"]*"' | cut -d'"' -f4)
check "Release raven-web runs the newest 6.7.x chart" has_chart team-raven raven-web "podinfo-$want"
kept() { has_chart team-raven raven-web "podinfo-$want" && uses_value team-raven raven-web '"message":"Raven"' && uses_value team-raven raven-web '"logLevel":"warn"'; }
check "The custom values were kept" kept
