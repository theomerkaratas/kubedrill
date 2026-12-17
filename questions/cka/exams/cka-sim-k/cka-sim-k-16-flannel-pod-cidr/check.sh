source /questions/_shared/exam.sh
like "The network is 10.213.0.0/16" k-flannel configmap/kube-flannel-cfg '{.data.net-conf\.json}' '"Network": *"10.213.0.0/16"'
soon "The DaemonSet is ready" 'out=$(kubectl -n k-flannel get ds kube-flannel-ds -o jsonpath="{.status.numberReady}") && [ "${out:-0}" -ge 1 ]'
