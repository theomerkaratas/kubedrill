source /questions/_shared/exam.sh
eq "2 replicas" kustomize-110 deploy/web '{.spec.replicas}' 2
