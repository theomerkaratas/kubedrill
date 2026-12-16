has_chart() { helm list -n "$1" --filter "^$2\$" --deployed -o json | grep -q "\"chart\":\"$3\""; }
is_deployed() { helm list -n "$1" --filter "^$2\$" --deployed -q | grep -qx "$2"; }
value_is() { [ "$(kubectl -n "$1" get deployment "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }
uses_value() { helm get values "$2" -n "$1" -o json | grep -qF "$3"; }

repo() { helm repo list -o json | grep -q '"name":"acme","url":"https://stefanprodan.github.io/podinfo/\?"'; }
check "Repository acme is configured" repo
check "repos.txt contains the repository list" on "$CONTROLPLANE" "grep -q '^acme' /course/31/repos.txt"
check "Release acme-web is deployed with chart 6.7.1" has_chart team-phoenix acme-web podinfo-6.7.1
