source /questions/_shared/exam.sh
eq "one has 2" workloads-44 deploy/one '{.spec.replicas}' 2
eq "two has 2" workloads-44 deploy/two '{.spec.replicas}' 2
eq "three still has 1" workloads-44 deploy/three '{.spec.replicas}' 1
