source /questions/_shared/learn.sh
t() { file_is /course/nn01/ip.txt "$(kubectl get node cka-control-plane -o jsonpath='{.status.addresses[?(@.type=="InternalIP")].address}')"; }
check "ip.txt has the internal IP" t
