source /questions/_shared/learn.sh
t39() { on "$CONTROLPLANE" 'cd /course/ct28; test -s out/admin.conf'; }
check "out/admin.conf exists" t39
t40() { on "$CONTROLPLANE" 'cd /course/ct28; awk "/client-certificate-data/{print \$2}" out/admin.conf | base64 -d | openssl verify -CAfile /etc/kubernetes/pki/ca.crt'; }
check "Its client certificate is signed by the cluster CA" t40
