source /questions/_shared/exam.sh
fresh_ns ingress-39
kubectl -n ingress-39 create ingress secure --rule='pay.kubedrill.local/*=pay:80'
node_sh <<'SH'
openssl req -x509 -newkey rsa:2048 -nodes -keyout /tmp/k.pem -out /tmp/c.pem -subj /CN=pay.kubedrill.local -days 1 2>/dev/null
kubectl -n ingress-39 create secret tls pay-tls --key /tmp/k.pem --cert /tmp/c.pem
SH
