source /questions/_shared/learn.sh
t27() { on "$CONTROLPLANE" 'cd /course/ct24; openssl verify -CAfile pki/ca.crt pki/apiserver.crt'; }
check "apiserver.crt is signed by ca.crt" t27
t28() { on "$CONTROLPLANE" 'cd /course/ct24; openssl verify -CAfile pki/etcd/ca.crt pki/apiserver-etcd-client.crt'; }
check "apiserver-etcd-client.crt is signed by etcd/ca.crt" t28
t29() { on "$CONTROLPLANE" 'cd /course/ct24; openssl verify -CAfile pki/front-proxy-ca.crt pki/front-proxy-client.crt'; }
check "front-proxy-client.crt is signed by front-proxy-ca.crt" t29
t30() { on "$CONTROLPLANE" 'cd /course/ct24; test -s pki/sa.key && test -s pki/sa.pub'; }
check "The ServiceAccount key pair exists" t30
