source /questions/_shared/exam.sh
check "demo is deployed" deployed helm-101 demo
eq "2 replicas" helm-101 deploy/demo-hello '{.spec.replicas}' 2
