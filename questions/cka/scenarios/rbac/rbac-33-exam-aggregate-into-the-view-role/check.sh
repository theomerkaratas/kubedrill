source /questions/_shared/exam.sh
eq "The new ClusterRole is labelled for aggregation" default clusterrole/rx-view-storage '{.metadata.labels.rbac\.authorization\.k8s\.io/aggregate-to-view}' true
soon "view includes StorageClasses" 'kubectl get clusterrole view -o jsonpath="{.rules[*].resources}" | grep -q storageclasses'
