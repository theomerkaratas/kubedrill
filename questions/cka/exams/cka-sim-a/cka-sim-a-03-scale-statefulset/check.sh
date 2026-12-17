source /questions/_shared/learn.sh
check "StatefulSet ledger has 1 replica(s)" is project-orion statefulset/ledger '{.spec.replicas}' '1'
