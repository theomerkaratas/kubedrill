source /questions/_shared/exam.sh
run "A token with that description exists" 'kubeadm token list | grep -q worker-rack-7'
run "join.sh contains a full join command" "grep -Eq 'kubeadm join .+ --token [a-z0-9.]+ .*--discovery-token-ca-cert-hash sha256:' /course/kubeadm-36/join.sh"
