source /questions/_shared/learn.sh
check "StatefulSet search has 2 replica(s)" is project-delta statefulset/search '{.spec.replicas}' '2'
