source /questions/_shared/learn.sh
t14() { on "$CONTROLPLANE" 'cd /course/ct19; head -1 vendor.crt | grep -q "BEGIN CERTIFICATE"'; }
check "vendor.crt is PEM" t14
t15() { on "$CONTROLPLANE" 'cd /course/ct19; [ "$(openssl x509 -in vendor.crt -outform der | sha256sum)" = "$(sha256sum < vendor.der)" ]'; }
check "It is the same certificate" t15
