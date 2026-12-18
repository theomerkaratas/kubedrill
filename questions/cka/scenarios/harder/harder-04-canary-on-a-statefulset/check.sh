source /questions/_shared/constraint.sh
soon "cache-3 runs nginx:1.27-alpine" '[ "$(kubectl -n harder-04 get pod cache-3 -o jsonpath="{.spec.containers[0].image}")" = nginx:1.27-alpine ]'
eq "cache-0 still runs the old image" harder-04 pod/cache-0 '{.spec.containers[0].image}' nginx:1.26-alpine
eq "cache-1 still runs the old image" harder-04 pod/cache-1 '{.spec.containers[0].image}' nginx:1.26-alpine
eq "cache-2 still runs the old image" harder-04 pod/cache-2 '{.spec.containers[0].image}' nginx:1.26-alpine
eq "The strategy is RollingUpdate" harder-04 statefulset/cache '{.spec.updateStrategy.type}' RollingUpdate
eq "The partition holds the other Pods back" harder-04 statefulset/cache '{.spec.updateStrategy.rollingUpdate.partition}' 3
frozen "The StatefulSet was not recreated and still has 4 replicas" h04 statefulset/cache harder-04 '{.metadata.uid} {.spec.replicas}'
