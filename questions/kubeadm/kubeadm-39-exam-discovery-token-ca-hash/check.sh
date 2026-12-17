source /questions/_shared/exam.sh
run "The hash is correct" '[ "$(tr -d "[:space:]" < /course/kubeadm-39/hash)" = "sha256:$(openssl x509 -pubkey -noout -in /etc/kubernetes/pki/ca.crt | openssl pkey -pubin -outform der | sha256sum | cut -d" " -f1)" ]'
