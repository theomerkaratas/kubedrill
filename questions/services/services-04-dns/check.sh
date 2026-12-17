source /questions/_shared/learn.sh
ip() { file_is /course/sv04/ip.txt "$(kubectl -n kube-system get svc kube-dns -o jsonpath='{.spec.clusterIP}')"; }
check "ip.txt has the address of kube-dns" ip
