source /questions/_shared/exam.sh
run "staticPodPath is correct" '[ "$(tr -d "[:space:]" < /course/kubeadm-43/static-path)" = /etc/kubernetes/manifests ]'
run "clusterDNS is correct" '[ "$(tr -d "[:space:]" < /course/kubeadm-43/dns)" = "$(kubectl -n kube-system get svc kube-dns -o jsonpath={.spec.clusterIP})" ]'
