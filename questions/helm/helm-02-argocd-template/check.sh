has_chart() { helm list -n "$1" --filter "^$2\$" --deployed -o json | grep -q "\"chart\":\"$3\""; }
is_deployed() { helm list -n "$1" --filter "^$2\$" --deployed -q | grep -qx "$2"; }
value_is() { [ "$(kubectl -n "$1" get deployment "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }
uses_value() { helm get values "$2" -n "$1" -o json | grep -qF "$3"; }

repo_ok() { helm repo list -o json | grep -q '"name":"argo","url":"https://argoproj.github.io/argo-helm/\?"'; }
f=/course/2/argocd.yaml
check "Repository argo is configured" repo_ok
check "Namespace argocd exists" kubectl get namespace argocd
check "The manifests were rendered from chart version 7.7.3" on "$CONTROLPLANE" "grep -q 'helm.sh/chart: argo-cd-7.7.3' $f"
check "The manifests target Namespace argocd" on "$CONTROLPLANE" "grep -Eq 'namespace: \"?argocd\"?' $f"
check "The manifests contain no CRDs" on "$CONTROLPLANE" "test -s $f && ! grep -q '^kind: CustomResourceDefinition' $f"
if [ -z "$(helm list -n argocd -a -q 2>/dev/null)" ] && on "$CONTROLPLANE" "test -s $f"; then pass "Nothing was installed"; else fail "The manifests are rendered and nothing is installed"; fi
