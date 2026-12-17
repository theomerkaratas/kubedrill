source /questions/_shared/learn.sh
t33() { on "$CONTROLPLANE" 'cd /course/ct26; [ "$(openssl x509 -in pki/apiserver.crt -noout -serial)" != "$(cat .apiserver)" ]'; }
check "apiserver.crt has a new serial number" t33
t34() { on "$CONTROLPLANE" 'cd /course/ct26; openssl verify -CAfile pki/ca.crt pki/apiserver.crt'; }
check "It is still signed by the same CA" t34
t35() { on "$CONTROLPLANE" 'cd /course/ct26; [ "$(openssl x509 -in pki/front-proxy-client.crt -noout -serial)" = "$(cat .front)" ]'; }
check "front-proxy-client.crt was not touched" t35
