source /questions/_shared/exam.sh
node_sh <<'SH'
kubectl -n kube-system delete secret bootstrap-token-kd9902 bootstrap-token-kd9903 --ignore-not-found
kubeadm token create kd9902.aaaabbbbccccdddd
kubeadm token create kd9903.aaaabbbbccccdddd
SH
