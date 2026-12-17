source /questions/_shared/learn.sh
fresh_ns ig03
fresh_dir /course/ig03
on "$CONTROLPLANE" 'openssl req -x509 -newkey rsa:2048 -nodes -days 1 -subj /CN=secure.example.com -keyout /course/ig03/k -out /course/ig03/c 2>/dev/null && KUBECONFIG=/etc/kubernetes/admin.conf kubectl -n ig03 create secret tls secure-tls --cert=/course/ig03/c --key=/course/ig03/k'
kubectl -n ig03 create ingress secure --rule='secure.example.com/*=web:80'
