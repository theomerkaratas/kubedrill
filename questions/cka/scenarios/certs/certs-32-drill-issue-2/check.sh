source /questions/_shared/learn.sh
t1() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; cd /course/drces32; openssl verify -CAfile ca.crt bruno.crt'; }
check "bruno.crt is signed by the CA" t1
t2() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; cd /course/drces32; openssl x509 -in bruno.crt -noout -subject | grep -Eq "CN ?= ?bruno"'; }
check "The Common Name is bruno" t2
