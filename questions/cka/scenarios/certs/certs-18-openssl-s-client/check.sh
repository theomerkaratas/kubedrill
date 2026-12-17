source /questions/_shared/learn.sh
t13() { on "$CONTROLPLANE" 'cd /course/ct18; [ "$(openssl x509 -in served.crt -noout -fingerprint -sha256)" = "$(openssl s_client -connect 127.0.0.1:6443 </dev/null 2>/dev/null | openssl x509 -noout -fingerprint -sha256)" ]'; }
check "served.crt is the certificate the API server presents" t13
