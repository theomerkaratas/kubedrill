source /questions/_shared/exam.sh
P=pod/grape-pod
eq "web uses nginx:1.27-alpine" k-grape $P '{.spec.containers[?(/course/sim-k/5.name=="web")].image}' nginx:1.27-alpine
like "web mounts at /var/log/nginx" k-grape $P '{.spec.containers[?(/course/sim-k/5.name=="web")].volumeMounts[*].mountPath}' /var/log/nginx
eq "helper uses busybox:1.36" k-grape $P '{.spec.containers[?(/course/sim-k/5.name=="helper")].image}' busybox:1.36
like "helper mounts at /usr/src" k-grape $P '{.spec.containers[?(/course/sim-k/5.name=="helper")].volumeMounts[*].mountPath}' /usr/src
like "grape-logs is an emptyDir" k-grape $P '{.spec.volumes[?(/course/sim-k/5.name=="grape-logs")].emptyDir}' '[{]'
soon "Both containers are ready" '[ "$(kubectl -n k-grape get pod grape-pod -o jsonpath="{.status.containerStatuses[*].ready}")" = "true true" ]'
