source /questions/_shared/learn.sh
t1() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; cd /course/drces35; openssl verify -CAfile ca.crt emre.crt'; }
check "emre.crt is signed by the CA" t1
t2() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; cd /course/drces35; openssl x509 -in emre.crt -noout -subject | grep -Eq "CN ?= ?emre"'; }
check "The Common Name is emre" t2
