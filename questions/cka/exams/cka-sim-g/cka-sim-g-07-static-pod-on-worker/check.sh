source /questions/_shared/exam.sh
soon "nginx-guardian-cka-worker is running" '[ "$(kubectl get pod nginx-guardian-cka-worker -o jsonpath="{.status.phase}")" = Running ]'
eq "It is a static Pod" default pod/nginx-guardian-cka-worker '{.metadata.ownerReferences[0].kind}' Node
eq "It uses nginx:1.27-alpine" default pod/nginx-guardian-cka-worker '{.spec.containers[0].image}' nginx:1.27-alpine
like "It is restarted on failure" default pod/nginx-guardian-cka-worker '{.spec.restartPolicy}' '^(Always|OnFailure)$'
