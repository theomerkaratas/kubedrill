source /questions/_shared/exam.sh
run "The join command is saved" 'grep -Eq "kubeadm join .*--token [a-z0-9]{6}\.[a-z0-9]{16}" /course/sim-e/6/join.sh'
run "Its token exists with the description afternoon-worker" 'id=$(grep -Eo "[a-z0-9]{6}\.[a-z0-9]{16}" /course/sim-e/6/join.sh | head -1 | cut -d. -f1); kubectl -n kube-system get secret bootstrap-token-$id -o jsonpath="{.data.description}" | base64 -d | grep -qx afternoon-worker'
run "The token expires within 2 hours" 'id=$(grep -Eo "[a-z0-9]{6}\.[a-z0-9]{16}" /course/sim-e/6/join.sh | head -1 | cut -d. -f1); e=$(kubectl -n kube-system get secret bootstrap-token-$id -o jsonpath="{.data.expiration}" | base64 -d); [ $(( $(date -d "$e" +%s) - $(date +%s) )) -le 7260 ]'
run "The expiration report is saved" 'grep -q apiserver /course/sim-e/6/certs && grep -qi "expires" /course/sim-e/6/certs'
