source /questions/_shared/learn.sh
v() { on "$CONTROLPLANE" 'openssl verify -CAfile /etc/kubernetes/pki/ca.crt /course/ct10/user.crt'; }
check "user.crt is signed by the cluster CA" v
