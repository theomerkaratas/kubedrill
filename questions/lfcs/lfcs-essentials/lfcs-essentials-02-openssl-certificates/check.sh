source /questions/_shared/linux.sh
chk "/root/lfcs-cn.txt has the common name of given.crt" <<'EOF'
[ "$(tr -d '[:space:]' < /root/lfcs-cn.txt)" = legacy.lfcs.test ]
EOF
chk "server.crt is for www.lfcs.test with the matching SAN" <<'EOF'
openssl x509 -in /srv/lfcs-tls/server.crt -noout -subject | grep 'CN *= *www.lfcs.test' >/dev/null
openssl x509 -in /srv/lfcs-tls/server.crt -noout -ext subjectAltName | grep 'DNS:www.lfcs.test' >/dev/null
EOF
chk "server.crt is valid for about 365 days" <<'EOF'
openssl x509 -in /srv/lfcs-tls/server.crt -noout -checkend $((360*86400)) >/dev/null
! openssl x509 -in /srv/lfcs-tls/server.crt -noout -checkend $((370*86400)) >/dev/null
EOF
chk "server.key belongs to server.crt and is only readable by its owner" <<'EOF'
[ "$(openssl x509 -in /srv/lfcs-tls/server.crt -noout -pubkey)" = "$(openssl pkey -in /srv/lfcs-tls/server.key -pubout)" ]
[ "$(stat -c %a /srv/lfcs-tls/server.key)" = 600 ]
EOF
