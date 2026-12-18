source /questions/_shared/constraint.sh
eq "The Secret holds the new password" harder-05 secret/db-pass '{.data.password}' "$(printf n3w-p4ss | base64)"
every_pod() { local p; for p in $(kubectl -n harder-05 get pod -l app=app -o name); do [ "$(kubectl -n harder-05 exec "$p" -- printenv DB_PASS)" = n3w-p4ss ] || return 1; done; }
check "Every Pod runs with the new password" every_pod
eq "3 Pods are ready" harder-05 deploy/app '{.status.readyReplicas}' 3
eq "The update never takes a Pod away first" harder-05 deploy/app '{.spec.strategy.rollingUpdate.maxUnavailable}' 0
frozen "The Deployment was not recreated" h05 deploy/app harder-05 '{.metadata.uid}'
