has_chart() { helm list -n "$1" --filter "^$2\$" --deployed -o json | grep -q "\"chart\":\"$3\""; }
is_deployed() { helm list -n "$1" --filter "^$2\$" --deployed -q | grep -qx "$2"; }
value_is() { [ "$(kubectl -n "$1" get deployment "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }
uses_value() { helm get values "$2" -n "$1" -o json | grep -qF "$3"; }

check "Release banner is deployed in Namespace team-vela" is_deployed team-vela banner
motd() { kubectl -n team-vela get configmap banner-motd -o jsonpath='{.data.motd}' | grep -qF "$1"; }
check "The first line of the file is in the Release" motd "Maintenance on Saturday, 02:00 to 04:00."
check "The last line of the file is in the Release" motd "Questions go to support."
