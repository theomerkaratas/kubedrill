source /questions/_shared/exam.sh
eq "The Service is headless" hardtasks-32 svc/store '{.spec.clusterIP}' None
eq "serviceName is store" hardtasks-32 sts/store '{.spec.serviceName}' store
soon "2 Pods are ready" '[ "$(kubectl -n hardtasks-32 get sts store -o jsonpath="{.status.readyReplicas}")" = 2 ]'
