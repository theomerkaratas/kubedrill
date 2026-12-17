source /questions/_shared/exam.sh
fresh_dir /course/certs-43
node_sh <<'KUBEDRILL_SETUP'
kubectl delete csr cx-selin --ignore-not-found
openssl req -newkey rsa:2048 -nodes -subj /CN=selin -keyout /course/certs-43/selin.key -out /course/certs-43/selin.csr 2>/dev/null
KUBEDRILL_SETUP
