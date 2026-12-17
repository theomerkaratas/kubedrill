source /questions/_shared/learn.sh
check "Token drill4 exists" kubectl -n kube-system get secret bootstrap-token-drill4
