source /questions/_shared/exam.sh
fresh_dir /course/certs-46
node_sh <<'KUBEDRILL_SETUP'
for k in k1 k2 k3; do openssl genrsa -out /course/certs-46/$k.pem 2048 2>/dev/null; done
openssl req -x509 -key /course/certs-46/k2.pem -subj /CN=server -days 5 -out /course/certs-46/server.crt
KUBEDRILL_SETUP
