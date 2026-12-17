source /questions/_shared/exam.sh
run "The overlay renders no Service" '! kubectl kustomize /course/kustomize-95/overlay | grep -q "kind: Service"'
run "Deployment web is applied" 'kubectl -n kx-nosvc get deploy web'
run "The base still has the Service" "grep -q 'kind: Service' /course/kustomize-95/base/service.yaml"
