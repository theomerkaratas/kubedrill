source /questions/_shared/exam.sh
kubectl delete csr lena-engineer --ignore-not-found
fresh_ns g-dev
fresh_dir /course/sim-g/5
node_sh <<'SH'
openssl req -new -newkey rsa:2048 -nodes -keyout /course/sim-g/5/lena.key -subj /CN=lena -out /course/sim-g/5/lena.csr 2>/dev/null
SH
