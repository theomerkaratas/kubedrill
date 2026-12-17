source /questions/_shared/exam.sh
eq "3 replicas in the cluster" kx-orders deployment/web '{.spec.replicas}' 3
run "The base still has 1" "grep -q 'replicas: 1' /course/kustomize-81/base/deployment.yaml"
