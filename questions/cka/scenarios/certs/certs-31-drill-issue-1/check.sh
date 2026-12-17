source /questions/_shared/learn.sh
t1() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; cd /course/drces31; openssl verify -CAfile ca.crt alice.crt'; }
check "alice.crt is signed by the CA" t1
t2() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; cd /course/drces31; openssl x509 -in alice.crt -noout -subject | grep -Eq "CN ?= ?alice"'; }
check "The Common Name is alice" t2
