source /questions/_shared/troubleshoot.sh
broken_cluster
on kube-new "sed -i 's|clientCAFile: .*|clientCAFile: /etc/kubernetes/pki/ca.cert|' /var/lib/kubelet/config.yaml && systemctl restart kubelet" || true
