source /questions/_shared/learn.sh
check "web has 5 replicas" is drkue74 deploy/web '{.spec.replicas}' '5'
