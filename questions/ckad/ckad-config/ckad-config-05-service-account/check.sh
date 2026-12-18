source /questions/_shared/exam.sh
check "ServiceAccount reporter exists" kubectl -n ckad-service-account get serviceaccount reporter
eq "The Pod runs as reporter" ckad-service-account pod/report-pod '{.spec.serviceAccountName}' reporter
eq "automountServiceAccountToken is false" ckad-service-account pod/report-pod '{.spec.automountServiceAccountToken}' false
soon "The Pod is running" '[ "$(kubectl -n ckad-service-account get pod report-pod -o jsonpath="{.status.phase}")" = Running ]'
run "No token is mounted" '! kubectl -n ckad-service-account exec report-pod -- ls /var/run/secrets/kubernetes.io/serviceaccount'
