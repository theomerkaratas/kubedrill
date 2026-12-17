source /questions/_shared/learn.sh
check "Pod app is running" is ad04 pod/app '{.status.phase}' 'Running'
l() { [ "$(kubectl get namespace ad04 -o jsonpath='{.metadata.labels.pod-security\.kubernetes\.io/enforce}')" = restricted ]; }
check "The Namespace has enforce=restricted" l
