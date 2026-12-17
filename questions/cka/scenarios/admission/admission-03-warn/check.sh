source /questions/_shared/learn.sh
l() { [ "$(kubectl get namespace ad03 -o jsonpath='{.metadata.labels.pod-security\.kubernetes\.io/warn}')" = restricted ]; }
check "The Namespace has warn=restricted" l
ok() { kubectl -n ad03 run probe --image=nginx --dry-run=server; }
check "Ordinary Pods are still admitted" ok
