source /questions/_shared/learn.sh
check "Deployment web has 3 replicas" is api07 deployment/web '{.spec.replicas}' 3
