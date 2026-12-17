source /questions/_shared/learn.sh
t() { file_is /course/nn08/cidr.txt "$(kubectl get node cka-worker -o jsonpath='{.spec.podCIDR}')"; }
check "cidr.txt has the Pod CIDR of cka-worker" t
