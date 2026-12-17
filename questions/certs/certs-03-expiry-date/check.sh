source /questions/_shared/learn.sh
e() { on "$CONTROLPLANE" '[ "$(cat /course/ct03/end.txt)" = "$(openssl x509 -in /etc/kubernetes/pki/apiserver.crt -noout -enddate)" ]'; }
check "end.txt has the notAfter line" e
