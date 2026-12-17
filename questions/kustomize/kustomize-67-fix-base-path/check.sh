source /questions/_shared/learn.sh
check "web runs with 2 replicas" is kz67 deploy/web '{.spec.replicas}' '2'
