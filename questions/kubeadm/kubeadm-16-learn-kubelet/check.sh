source /questions/_shared/learn.sh
check "static-path.txt has the static Pod directory" file_is /course/ka16/static-path.txt /etc/kubernetes/manifests
c_dns_txt() { local want; want=$(on "$CONTROLPLANE" 'KUBECONFIG=/etc/kubernetes/admin.conf kubectl -n kube-system get svc kube-dns -o jsonpath='"'"'{.spec.clusterIP}'"'"'') && [ -n "$want" ] && file_is /course/ka16/dns.txt "$(echo "$want" | tr -d '[:space:]')"; }
check 'dns.txt has the cluster DNS address' c_dns_txt
