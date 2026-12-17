source /questions/_shared/learn.sh
t16() { on "$CONTROLPLANE" 'cd /course/ct20; [ "$(cat fingerprint.txt)" = "$(openssl x509 -in /etc/kubernetes/pki/ca.crt -noout -fingerprint -sha256)" ]'; }
check "fingerprint.txt has the SHA-256 fingerprint of the CA" t16
