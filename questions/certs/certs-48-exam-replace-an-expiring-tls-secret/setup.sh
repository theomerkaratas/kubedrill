source /questions/_shared/exam.sh
fresh_ns tls-web
fresh_dir /course/certs-48
node_sh <<'KUBEDRILL_SETUP'
openssl req -x509 -newkey rsa:2048 -nodes -subj /CN=lab-ca -days 30 -keyout /course/certs-48/ca.key -out /course/certs-48/ca.crt 2>/dev/null
leaf() { # name subject days san
  openssl req -newkey rsa:2048 -nodes -subj "$2" -keyout /course/certs-48/$1.key -out /tmp/kd.csr 2>/dev/null
  openssl x509 -req -in /tmp/kd.csr -CA /course/certs-48/ca.crt -CAkey /course/certs-48/ca.key -CAcreateserial -days $3 -out /course/certs-48/$1.crt -extfile <(echo "subjectAltName=$4") 2>/dev/null
}
leaf old /CN=web.lab 1 DNS:web.lab
leaf new /CN=web.lab 365 DNS:web.lab
kubectl -n tls-web create secret tls web-tls --cert=/course/certs-48/old.crt --key=/course/certs-48/old.key
KUBEDRILL_SETUP
