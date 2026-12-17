source /questions/_shared/learn.sh
check "web has 4 replicas" is drkue73 deploy/web '{.spec.replicas}' '4'
