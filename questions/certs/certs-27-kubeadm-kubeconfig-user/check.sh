source /questions/_shared/learn.sh
t36() { on "$CONTROLPLANE" 'cd /course/ct27; awk "/client-certificate-data/{print \$2}" lena.conf | base64 -d | openssl x509 -noout -subject | grep -Eq "CN ?= ?lena"'; }
check "The certificate is for user lena" t36
t37() { on "$CONTROLPLANE" 'cd /course/ct27; awk "/client-certificate-data/{print \$2}" lena.conf | base64 -d | openssl x509 -noout -subject | grep -Eq "O ?= ?auditors"'; }
check "It is in group auditors" t37
t38() { on "$CONTROLPLANE" 'cd /course/ct27; awk "/client-certificate-data/{print \$2}" lena.conf | base64 -d | openssl verify -CAfile pki/ca.crt'; }
check "It is signed by the CA in pki/" t38
