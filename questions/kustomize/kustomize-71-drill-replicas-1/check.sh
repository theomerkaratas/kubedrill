source /questions/_shared/learn.sh
check "web has 2 replicas" is drkue71 deploy/web '{.spec.replicas}' '2'
