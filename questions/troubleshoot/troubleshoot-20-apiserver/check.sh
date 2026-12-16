source /questions/_shared/troubleshoot.sh
check "The API server is healthy" remote 'kubectl get --raw=/readyz --request-timeout=10s'
check "It talks to etcd on port 2379" on kube-new 'grep -q -- "--etcd-servers=https://127.0.0.1:2379" /etc/kubernetes/manifests/kube-apiserver.yaml'
