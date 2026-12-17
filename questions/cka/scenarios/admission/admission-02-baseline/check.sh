source /questions/_shared/learn.sh
l() { [ "$(kubectl get namespace ad02 -o jsonpath='{.metadata.labels.pod-security\.kubernetes\.io/enforce}')" = baseline ]; }
check "The Namespace has enforce=baseline" l
no() { local out; out=$(kubectl -n ad02 run probe --image=nginx --privileged --dry-run=server 2>&1) && return 1; echo "$out" | grep -q PodSecurity; }
check "A privileged Pod is refused" no
