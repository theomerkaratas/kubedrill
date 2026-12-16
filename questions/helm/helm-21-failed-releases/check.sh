has_chart() { helm list -n "$1" --filter "^$2\$" --deployed -o json | grep -q "\"chart\":\"$3\""; }
is_deployed() { helm list -n "$1" --filter "^$2\$" --deployed -q | grep -qx "$2"; }
value_is() { [ "$(kubectl -n "$1" get deployment "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }
uses_value() { helm get values "$2" -n "$1" -o json | grep -qF "$3"; }

check "failed.txt lists exactly the two failed Releases" on "$CONTROLPLANE" '[ "$(tr -d "[:blank:]\r" < /course/21/failed.txt | grep . | sort)" = "$(printf "lab21-a/search\nlab21-c/exporter")" ]'
gone() { local out; out=$(helm list -n "$1" -a -q) && ! grep -qx "$2" <<<"$out"; }
check "Release search is uninstalled" gone lab21-a search
check "Release exporter is uninstalled" gone lab21-c exporter
safe() { gone lab21-a search && gone lab21-c exporter && is_deployed lab21-b gateway; }
check "The healthy Release was not touched" safe
