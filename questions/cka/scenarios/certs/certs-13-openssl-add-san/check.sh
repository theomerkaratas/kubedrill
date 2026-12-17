source /questions/_shared/learn.sh
t6() { on "$CONTROLPLANE" 'cd /course/ct13; openssl verify -CAfile ca.crt shop.crt'; }
check "It is signed by the CA" t6
t7() { on "$CONTROLPLANE" 'cd /course/ct13; openssl x509 -in shop.crt -noout -checkhost shop.local | grep -q "does match"'; }
check "Valid for shop.local" t7
t8() { on "$CONTROLPLANE" 'cd /course/ct13; openssl x509 -in shop.crt -noout -checkhost shop.prod.svc | grep -q "does match"'; }
check "Valid for shop.prod.svc" t8
t9() { on "$CONTROLPLANE" 'cd /course/ct13; openssl x509 -in shop.crt -noout -checkip 10.96.50.5 | grep -q "does match"'; }
check "Valid for 10.96.50.5" t9
