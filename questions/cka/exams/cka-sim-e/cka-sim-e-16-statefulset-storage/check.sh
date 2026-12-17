source /questions/_shared/exam.sh
eq "2 replicas are ready" e-metrics sts/tsdb '{.status.readyReplicas}' 2
eq "tsdb-0 has its own claim" e-metrics pvc/series-tsdb-0 '{.status.phase}' Bound
eq "tsdb-1 has its own claim" e-metrics pvc/series-tsdb-1 '{.status.phase}' Bound
eq "The volume is mounted at /var/lib/tsdb" e-metrics sts/tsdb '{.spec.template.spec.containers[0].volumeMounts[0].mountPath}' /var/lib/tsdb
