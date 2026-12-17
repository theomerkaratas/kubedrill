source /questions/_shared/learn.sh
check "web has 6 replicas" is drkue75 deploy/web '{.spec.replicas}' '6'
