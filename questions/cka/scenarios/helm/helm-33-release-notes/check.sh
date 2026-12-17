has_chart() { helm list -n "$1" --filter "^$2\$" --deployed -o json | grep -q "\"chart\":\"$3\""; }
is_deployed() { helm list -n "$1" --filter "^$2\$" --deployed -q | grep -qx "$2"; }
value_is() { [ "$(kubectl -n "$1" get deployment "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }
uses_value() { helm get values "$2" -n "$1" -o json | grep -qF "$3"; }

check "notes.txt contains the notes of the Release" on "$CONTROLPLANE" 'grep -q "Thank you for installing console" /course/33/notes.txt'
check "url.txt contains the admin URL" on "$CONTROLPLANE" '[ "$(tr -d "[:space:]" < /course/33/url.txt)" = http://console.internal:7443/admin ]'
