has_chart() { helm list -n "$1" --filter "^$2\$" --deployed -o json | grep -q "\"chart\":\"$3\""; }
is_deployed() { helm list -n "$1" --filter "^$2\$" --deployed -q | grep -qx "$2"; }
value_is() { [ "$(kubectl -n "$1" get deployment "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }
uses_value() { helm get values "$2" -n "$1" -o json | grep -qF "$3"; }

check "preview.txt shows chart version 6.7.1" on "$CONTROLPLANE" "grep -q 'helm.sh/chart: podinfo-6.7.1' /course/29/preview.txt"
check "preview.txt shows 3 replicas" on "$CONTROLPLANE" "grep -Eq 'replicas: *3' /course/29/preview.txt"
same() { on "$CONTROLPLANE" 'test -s /course/29/preview.txt' && has_chart team-indus quote-api podinfo-6.7.0 && [ "$(helm history quote-api -n team-indus -o json | grep -o '"revision"' | wc -l)" = 1 ]; }
check "The upgrade was not performed" same
