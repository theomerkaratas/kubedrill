source /questions/_shared/troubleshoot.sh
check "The kubelet is running and healthy" on kube-new 'systemctl is-active --quiet kubelet && curl -sf -m 5 http://127.0.0.1:10248/healthz'
check "Node kube-new is Ready" remote 'kubectl wait --for=condition=Ready node/kube-new --timeout=40s'
check "Client certificate authentication is still configured" on kube-new 'grep -q "clientCAFile: /etc/kubernetes/pki/ca.crt" /var/lib/kubelet/config.yaml'
