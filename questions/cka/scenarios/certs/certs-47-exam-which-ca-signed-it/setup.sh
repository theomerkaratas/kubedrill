source /questions/_shared/exam.sh
fresh_dir /course/certs-47
node_sh <<'KUBEDRILL_SETUP'
openssl req -x509 -newkey rsa:2048 -nodes -subj /CN=lab-ca -days 30 -keyout /course/certs-47/ca.key -out /course/certs-47/ca.crt 2>/dev/null
leaf() { # name subject days san
  openssl req -newkey rsa:2048 -nodes -subj "$2" -keyout /course/certs-47/$1.key -out /tmp/kd.csr 2>/dev/null
  openssl x509 -req -in /tmp/kd.csr -CA /course/certs-47/ca.crt -CAkey /course/certs-47/ca.key -CAcreateserial -days $3 -out /course/certs-47/$1.crt -extfile <(echo "subjectAltName=$4") 2>/dev/null
}
leaf two /CN=two 5 DNS:two
openssl req -x509 -newkey rsa:2048 -nodes -subj /CN=one -days 5 -keyout /course/certs-47/one.key -out /course/certs-47/one.crt 2>/dev/null
KUBEDRILL_SETUP
