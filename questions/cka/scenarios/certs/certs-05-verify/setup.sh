source /questions/_shared/learn.sh
fresh_ns ct05
fresh_dir /course/ct05
on "$CONTROLPLANE" 'cd /course/ct05; cp /etc/kubernetes/pki/apiserver.crt a.crt; cp /etc/kubernetes/pki/apiserver-kubelet-client.crt c.crt; openssl req -x509 -newkey rsa:2048 -nodes -days 1 -subj /CN=kube-apiserver -keyout /dev/null -out b.crt 2>/dev/null'
