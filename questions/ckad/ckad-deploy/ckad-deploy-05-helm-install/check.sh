source /questions/_shared/exam.sh
check "Release site is deployed" deployed ckad-helm-install site
eq "The Deployment has 2 replicas" ckad-helm-install deploy/site-hello '{.spec.replicas}' 2
eq "The ConfigMap says welcome" ckad-helm-install configmap/site-hello '{.data.message}' welcome
