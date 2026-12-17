source /questions/_shared/learn.sh
check "Token drill1 exists" kubectl -n kube-system get secret bootstrap-token-drill1
