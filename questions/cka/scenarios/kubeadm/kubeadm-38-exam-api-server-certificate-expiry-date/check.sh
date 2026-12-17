source /questions/_shared/exam.sh
run "The date is correct" '[ "$(tr -d "[:space:]" < /course/kubeadm-38/expiry)" = "$(date -u -d "$(openssl x509 -noout -enddate -in /etc/kubernetes/pki/apiserver.crt | cut -d= -f2)" +%F)" ]'
