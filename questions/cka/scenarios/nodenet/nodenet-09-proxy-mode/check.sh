source /questions/_shared/learn.sh
t() { file_is /course/nn09/mode.txt "$(kubectl -n kube-system get configmap kube-proxy -o yaml | awk '$1=="mode:"{print $2; exit}')"; }
check "mode.txt has the kube-proxy mode" t
