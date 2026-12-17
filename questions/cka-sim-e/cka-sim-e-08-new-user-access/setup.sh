source /questions/_shared/exam.sh
kubectl delete csr e-maya --ignore-not-found
fresh_ns e-apps
fresh_dir /course/sim-e/8
node_sh <<'SH'
openssl req -new -newkey rsa:2048 -nodes -keyout /course/sim-e/8/maya.key -subj /CN=maya -out /course/sim-e/8/maya.csr 2>/dev/null
SH
