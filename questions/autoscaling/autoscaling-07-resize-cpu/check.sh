source /questions/_shared/learn.sh
check "Request is 100m" is au07 pod/app '{.spec.containers[0].resources.requests.cpu}' '100m'
check "Limit is 200m" is au07 pod/app '{.spec.containers[0].resources.limits.cpu}' '200m'
same() { [ "$(kubectl -n au07 get pod app -o jsonpath='{.metadata.uid}')" = "$(on "$CONTROLPLANE" 'cat /var/tmp/au07.uid')" ]; }
check "It is still the same Pod" same
