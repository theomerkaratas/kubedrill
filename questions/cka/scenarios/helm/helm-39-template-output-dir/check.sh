has_chart() { helm list -n "$1" --filter "^$2\$" --deployed -o json | grep -q "\"chart\":\"$3\""; }
is_deployed() { helm list -n "$1" --filter "^$2\$" --deployed -q | grep -qx "$2"; }
value_is() { [ "$(kubectl -n "$1" get deployment "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }
uses_value() { helm get values "$2" -n "$1" -o json | grep -qF "$3"; }

d=/course/39/out/storefront/templates
check "The Deployment was rendered into its own file" on "$CONTROLPLANE" "grep -q 'kind: Deployment' $d/deployment.yaml"
check "The Service was rendered into its own file" on "$CONTROLPLANE" "grep -q 'kind: Service' $d/service.yaml"
check "It was rendered with 3 replicas for Release web" on "$CONTROLPLANE" "grep -q 'replicas: 3' $d/deployment.yaml && grep -q 'name: web' $d/deployment.yaml"
nothing() { on "$CONTROLPLANE" "test -s $d/deployment.yaml" && [ -z "$(helm list -A -a -q --filter '^web$')" ]; }
check "Nothing was installed" nothing
