source /questions/_shared/learn.sh
t1() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; cd /course/drces34; openssl verify -CAfile ca.crt dalia.crt'; }
check "dalia.crt is signed by the CA" t1
t2() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; cd /course/drces34; openssl x509 -in dalia.crt -noout -subject | grep -Eq "CN ?= ?dalia"'; }
check "The Common Name is dalia" t2
