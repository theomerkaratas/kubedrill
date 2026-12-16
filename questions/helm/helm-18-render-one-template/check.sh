has_chart() { helm list -n "$1" --filter "^$2\$" --deployed -o json | grep -q "\"chart\":\"$3\""; }
is_deployed() { helm list -n "$1" --filter "^$2\$" --deployed -q | grep -qx "$2"; }
value_is() { [ "$(kubectl -n "$1" get deployment "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }
uses_value() { helm get values "$2" -n "$1" -o json | grep -qF "$3"; }

f=/course/18/service.yaml
check "service.yaml contains a Service for Release preview" on "$CONTROLPLANE" "grep -q '^kind: Service' $f && grep -q 'name: preview-podinfo' $f"
check "It was rendered from chart version 6.7.1" on "$CONTROLPLANE" "grep -q 'helm.sh/chart: podinfo-6.7.1' $f"
check "The Service is of type NodePort on port 32080" on "$CONTROLPLANE" "grep -q 'type: NodePort' $f && grep -q 'nodePort: 32080' $f"
check "The file contains nothing but the Service" on "$CONTROLPLANE" "[ \"\$(grep -c '^kind:' $f)\" = 1 ] && grep -q '^kind: Service' $f"
nothing() { on "$CONTROLPLANE" "test -s $f" && [ -z "$(helm list -n dmz -a -q)" ] && [ -z "$(kubectl -n dmz get deployment,service -o name)" ]; }
check "Nothing was installed" nothing
