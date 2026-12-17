source /questions/_shared/exam.sh
eq "3 replicas" api-44 deploy/api '{.spec.replicas}' 3
