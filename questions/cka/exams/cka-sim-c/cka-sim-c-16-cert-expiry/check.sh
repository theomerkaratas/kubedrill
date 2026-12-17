source /questions/_shared/learn.sh
date_ok() { on "$CONTROLPLANE" 'grep -qF "$(openssl x509 -noout -enddate -in /etc/kubernetes/pki/front-proxy-client.crt | cut -d= -f2)" /course/sim-c/16/expiration'; }
check "The expiration date is correct" date_ok
check "renew.sh renews front-proxy-client" on "$CONTROLPLANE" "grep -Eq '^ *kubeadm +certs +renew +front-proxy-client *$' /course/sim-c/16/renew.sh"
