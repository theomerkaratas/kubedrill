source /questions/_shared/exam.sh
eq "The claim requests 90Mi" j-plum pvc/plum-claim '{.spec.resources.requests.storage}' 90Mi
soon "It is bound to j-plum-pv" '[ "$(kubectl -n j-plum get pvc plum-claim -o jsonpath="{.status.phase} {.spec.volumeName}")" = "Bound j-plum-pv" ]'
like "The Pod uses the claim" j-plum pod/plum-pod '{.spec.volumes[*].persistentVolumeClaim.claimName}' plum-claim
like "Mounted at /var/www/html" j-plum pod/plum-pod '{.spec.containers[0].volumeMounts[*].mountPath}' /var/www/html
soon "The Pod is running" '[ "$(kubectl -n j-plum get pod plum-pod -o jsonpath="{.status.phase}")" = Running ]'
