source /questions/_shared/learn.sh
t23() { on "$CONTROLPLANE" 'cd /course/ct23; openssl verify -CAfile pki/ca.crt pki/apiserver.crt'; }
check "Signed by the CA in pki/" t23
t24() { on "$CONTROLPLANE" 'cd /course/ct23; openssl x509 -in pki/apiserver.crt -noout -checkhost api.example.com | grep -q "does match"'; }
check "Valid for api.example.com" t24
t25() { on "$CONTROLPLANE" 'cd /course/ct23; openssl x509 -in pki/apiserver.crt -noout -checkip 203.0.113.10 | grep -q "does match"'; }
check "Valid for 203.0.113.10" t25
t26() { on "$CONTROLPLANE" 'cd /course/ct23; openssl x509 -in pki/apiserver.crt -noout -checkhost kubernetes.default | grep -q "does match"'; }
check "Still valid for kubernetes.default" t26
