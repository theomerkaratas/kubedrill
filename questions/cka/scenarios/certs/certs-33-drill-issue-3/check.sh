source /questions/_shared/learn.sh
t1() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; cd /course/drces33; openssl verify -CAfile ca.crt chen.crt'; }
check "chen.crt is signed by the CA" t1
t2() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; cd /course/drces33; openssl x509 -in chen.crt -noout -subject | grep -Eq "CN ?= ?chen"'; }
check "The Common Name is chen" t2
