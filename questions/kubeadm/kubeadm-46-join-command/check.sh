source /questions/_shared/exam.sh
run "It is a join command with token and CA hash" 'grep -qE "kubeadm join .*--token [a-z0-9]{6}\.[a-z0-9]{16}.*--discovery-token-ca-cert-hash sha256:[a-f0-9]{64}" /course/kubeadm/46/join.sh'
run "The token is valid" 't=$(grep -oE "[a-z0-9]{6}\.[a-z0-9]{16}" /course/kubeadm/46/join.sh | head -1); kubectl -n kube-system get secret bootstrap-token-${t%%.*}'
