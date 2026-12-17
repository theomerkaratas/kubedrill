source /questions/_shared/constraint.sh
eq "Production has 3 replicas" notes-prod deploy/notes '{.spec.replicas}' 3
eq "Staging has 1 replica" notes-staging deploy/notes '{.spec.replicas}' 1
run "The prod overlay renders 3 replicas" 'kubectl kustomize /course/exam-tasks/10/prod | grep -q "replicas: 3"'
run "The base was not touched" '[ "$(cat /course/exam-tasks/10/base/* | md5sum)" = "$(cat /var/lib/kubedrill/frozen/t10)" ]'
