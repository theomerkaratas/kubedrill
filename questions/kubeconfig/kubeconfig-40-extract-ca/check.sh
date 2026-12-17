source /questions/_shared/exam.sh
run "It is the cluster CA" '[ "$(openssl x509 -in /course/kubeconfig/40/ca.pem -noout -fingerprint)" = "$(openssl x509 -in /etc/kubernetes/pki/ca.crt -noout -fingerprint)" ]'
