source /questions/_shared/exam.sh
eq "3 replicas" kustomize-103 deploy/web '{.spec.replicas}' 3
run "It comes from the kustomization" 'kubectl kustomize /course/kustomize/103/app | grep -q "replicas: 3"'
