source /questions/_shared/learn.sh
check "StatefulSet queue has 2 replica(s)" is project-comet statefulset/queue '{.spec.replicas}' '2'
