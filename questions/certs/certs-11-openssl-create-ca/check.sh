source /questions/_shared/learn.sh
t1() { on "$CONTROLPLANE" 'cd /course/ct11; openssl x509 -in ca.crt -noout -subject | grep -Eq "CN ?= ?practice-ca"'; }
check "The Common Name is practice-ca" t1
t2() { on "$CONTROLPLANE" 'cd /course/ct11; openssl verify -CAfile ca.crt ca.crt'; }
check "It is signed by itself" t2
t3() { on "$CONTROLPLANE" 'cd /course/ct11; [ "$(openssl pkey -in ca.key -pubout)" = "$(openssl x509 -in ca.crt -noout -pubkey)" ]'; }
check "ca.key belongs to ca.crt" t3
