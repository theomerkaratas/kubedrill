source /questions/_shared/learn.sh
t4() { on "$CONTROLPLANE" 'cd /course/ct12; openssl verify -CAfile ca.crt app.crt'; }
check "app.crt is signed by the CA" t4
t5() { on "$CONTROLPLANE" 'cd /course/ct12; openssl x509 -in app.crt -noout -subject | grep -Eq "CN ?= ?app"'; }
check "app.crt is for app" t5
