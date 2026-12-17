source /questions/_shared/exam.sh
eq "Service ledger is headless" team-orion svc/ledger '{.spec.clusterIP}' None
eq "The StatefulSet is governed by it" team-orion sts/ledger '{.spec.serviceName}' ledger
eq "2 replicas are ready" team-orion sts/ledger '{.status.readyReplicas}' 2
eq "ledger-0 has its own claim" team-orion pvc/data-ledger-0 '{.status.phase}' Bound
eq "ledger-1 has its own claim" team-orion pvc/data-ledger-1 '{.status.phase}' Bound
eq "The volume is mounted at /data" team-orion sts/ledger '{.spec.template.spec.containers[0].volumeMounts[?(@.name=="data")].mountPath}' /data
