is() { [ "$(kubectl -n "$1" get "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }

d=deployment/prod-travel
check "Deployment prod-travel runs in k-travel" kubectl -n k-travel get deployment prod-travel
check "It has 2 replicas" is k-travel $d '{.spec.replicas}' 2
check "It uses nginx:1.27-alpine" is k-travel $d '{.spec.template.spec.containers[0].image}' nginx:1.27-alpine
check "It has the label env=prod" is k-travel $d '{.metadata.labels.env}' prod
check "The selector is unchanged" is k-travel $d '{.spec.selector.matchLabels}' '{"app":"travel"}'
cm() { local out; out=$(kubectl -n k-travel get configmap -o name) && grep -q '^configmap/prod-travel-config-' <<<"$out"; }
check "ConfigMap travel-config is generated" cm
