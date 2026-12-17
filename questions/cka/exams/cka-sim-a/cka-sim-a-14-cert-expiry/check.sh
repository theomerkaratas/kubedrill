source /questions/_shared/learn.sh
date_ok() { on "$CONTROLPLANE" 'grep -qF "$(openssl x509 -noout -enddate -in /etc/kubernetes/pki/apiserver.crt | cut -d= -f2)" /course/sim-a/14/expiration'; }
check "The expiration date is correct" date_ok
check "renew.sh renews apiserver" on "$CONTROLPLANE" "grep -Eq '^ *kubeadm +certs +renew +apiserver *$' /course/sim-a/14/renew.sh"
