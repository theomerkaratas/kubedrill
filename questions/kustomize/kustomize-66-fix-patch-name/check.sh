source /questions/_shared/learn.sh
check "web has 3 replicas" is kz66 deploy/web '{.spec.replicas}' '3'
