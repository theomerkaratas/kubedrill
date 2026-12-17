source /questions/_shared/exam.sh
eq "Cluster scoped" default crd/regions.c44.kubedrill.io '{.spec.scope}' Cluster
run "Region eu-west exists" 'kubectl get regions.c44.kubedrill.io eu-west'
