is() { [ "$(kubectl -n "$1" get "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }

check "The Deployment runs as ServiceAccount reporter" is k-reporting deployment/reporter '{.spec.template.spec.serviceAccountName}' reporter
cani() { kubectl auth can-i "$1" pods -n k-reporting --as=system:serviceaccount:k-reporting:reporter; }
check "reporter can list Pods" cani list
check "reporter can get Pods" cani get
least() { cani list && ! cani delete; }
check "reporter cannot delete Pods" least
managed() { on "$CONTROLPLANE" 'out=$(KUBECONFIG=/etc/kubernetes/admin.conf kubectl kustomize /course/k29) && grep -q "kind: ServiceAccount" <<<"$out" && grep -q "kind: Role$" <<<"$out" && grep -q "kind: RoleBinding" <<<"$out"'; }
check "All three resources are part of the kustomization" managed
