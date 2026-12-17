source /questions/_shared/learn.sh
t20() { on "$CONTROLPLANE" 'cd /course/ct22; openssl x509 -in pki/ca.crt -noout -subject | grep -Eq "CN ?= ?kubernetes"'; }
check "pki/ca.crt is a CA called kubernetes" t20
t21() { on "$CONTROLPLANE" 'cd /course/ct22; test -s pki/ca.key'; }
check "pki/ca.key exists" t21
t22() { on "$CONTROLPLANE" 'cd /course/ct22; [ ! -e pki/apiserver.crt ]'; }
check "Nothing else was generated" t22
