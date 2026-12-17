source /questions/_shared/learn.sh
check "Token drill3 exists" kubectl -n kube-system get secret bootstrap-token-drill3
