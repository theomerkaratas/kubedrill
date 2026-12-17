source /questions/_shared/exam.sh
run "The hash is right" '[ "$(xargs < /course/kubeadm/53/hash.txt)" = "sha256:$(openssl x509 -pubkey -in /etc/kubernetes/pki/ca.crt | openssl pkey -pubin -outform der | openssl dgst -sha256 -r | cut -d" " -f1)" ]'
