source /questions/_shared/exam.sh
run "The issuer is right" '[ "$(cat /course/certs/57/issuer.txt)" = "$(openssl x509 -in /etc/kubernetes/pki/apiserver-kubelet-client.crt -noout -issuer)" ]'
