source /questions/_shared/exam.sh
fresh_ns certs-53
fresh_dir /course/certs/53
node_sh <<'SH'
openssl req -x509 -newkey rsa:2048 -nodes -keyout /tmp/m.key -out /tmp/m.crt -subj /CN=billing.kubedrill.local -days 5 2>/dev/null
kubectl -n certs-53 create secret tls mystery-tls --cert=/tmp/m.crt --key=/tmp/m.key
SH
