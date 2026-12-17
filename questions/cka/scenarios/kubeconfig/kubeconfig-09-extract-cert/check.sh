source /questions/_shared/learn.sh
t() { on "$CONTROLPLANE" 'openssl verify -CAfile /etc/kubernetes/pki/ca.crt /course/kc09/client.crt'; }
check "client.crt is a valid client certificate of this cluster" t
