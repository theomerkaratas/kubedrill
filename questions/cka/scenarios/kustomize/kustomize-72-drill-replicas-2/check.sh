source /questions/_shared/learn.sh
check "web has 3 replicas" is drkue72 deploy/web '{.spec.replicas}' '3'
