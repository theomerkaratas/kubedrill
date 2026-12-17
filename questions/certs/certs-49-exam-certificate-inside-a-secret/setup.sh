source /questions/_shared/exam.sh
fresh_ns tls-api
fresh_dir /course/certs-49
node_sh <<'KUBEDRILL_SETUP'
openssl req -x509 -newkey rsa:2048 -nodes -subj /CN=lab-ca -days 30 -keyout /course/certs-49/ca.key -out /course/certs-49/ca.crt 2>/dev/null
leaf() { # name subject days san
  openssl req -newkey rsa:2048 -nodes -subj "$2" -keyout /course/certs-49/$1.key -out /tmp/kd.csr 2>/dev/null
  openssl x509 -req -in /tmp/kd.csr -CA /course/certs-49/ca.crt -CAkey /course/certs-49/ca.key -CAcreateserial -days $3 -out /course/certs-49/$1.crt -extfile <(echo "subjectAltName=$4") 2>/dev/null
}
leaf api /CN=api 77 DNS:api
kubectl -n tls-api create secret tls api-tls --cert=/course/certs-49/api.crt --key=/course/certs-49/api.key
KUBEDRILL_SETUP
