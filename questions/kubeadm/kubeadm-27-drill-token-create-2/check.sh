source /questions/_shared/learn.sh
check "Token drill2 exists" kubectl -n kube-system get secret bootstrap-token-drill2
