source /questions/_shared/learn.sh
t42() { on "$CONTROLPLANE" 'cd /course/ct30; [ "$(cat hash.txt)" = "sha256:$(openssl x509 -in /etc/kubernetes/pki/ca.crt -noout -pubkey | openssl pkey -pubin -outform der | sha256sum | cut -d\  -f1)" ]'; }
check "hash.txt has the discovery hash of the cluster CA" t42
