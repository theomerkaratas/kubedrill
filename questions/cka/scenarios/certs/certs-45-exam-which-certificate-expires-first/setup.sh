source /questions/_shared/exam.sh
fresh_dir /course/certs-45
node_sh <<'KUBEDRILL_SETUP'
openssl req -x509 -newkey rsa:2048 -nodes -subj /CN=lab-ca -days 30 -keyout /course/certs-45/ca.key -out /course/certs-45/ca.crt 2>/dev/null
leaf() { # name subject days san
  openssl req -newkey rsa:2048 -nodes -subj "$2" -keyout /course/certs-45/$1.key -out /tmp/kd.csr 2>/dev/null
  openssl x509 -req -in /tmp/kd.csr -CA /course/certs-45/ca.crt -CAkey /course/certs-45/ca.key -CAcreateserial -days $3 -out /course/certs-45/$1.crt -extfile <(echo "subjectAltName=$4") 2>/dev/null
}
leaf web /CN=web 25 DNS:web
leaf queue /CN=queue 3 DNS:queue
leaf cache /CN=cache 12 DNS:cache
KUBEDRILL_SETUP
