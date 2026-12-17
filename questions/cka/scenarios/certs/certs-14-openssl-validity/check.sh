source /questions/_shared/learn.sh
t10() { on "$CONTROLPLANE" 'cd /course/ct14; openssl verify -CAfile ca.crt temp.crt'; }
check "It is signed by the CA" t10
t11() { on "$CONTROLPLANE" 'cd /course/ct14; openssl x509 -in temp.crt -noout -checkend $((29*86400))'; }
check "Still valid in 29 days" t11
t12() { on "$CONTROLPLANE" 'cd /course/ct14; openssl x509 -in temp.crt -noout >/dev/null && ! openssl x509 -in temp.crt -noout -checkend $((31*86400))'; }
check "Expired in 31 days" t12
