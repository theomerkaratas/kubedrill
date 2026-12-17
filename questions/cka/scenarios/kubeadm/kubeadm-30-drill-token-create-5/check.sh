source /questions/_shared/learn.sh
check "Token drill5 exists" kubectl -n kube-system get secret bootstrap-token-drill5
