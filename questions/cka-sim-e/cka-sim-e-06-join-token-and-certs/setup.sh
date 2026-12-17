source /questions/_shared/exam.sh
fresh_dir /course/sim-e/6
node_sh <<'SH'
for t in $(kubeadm token list -o jsonpath='{.token}{"|"}{.description}{"\n"}' 2>/dev/null | grep '|afternoon-worker$' | cut -d'|' -f1); do kubeadm token delete "$t"; done
SH
