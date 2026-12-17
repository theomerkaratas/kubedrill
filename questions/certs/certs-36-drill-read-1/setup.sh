source /questions/_shared/learn.sh
fresh_ns drces36
fresh_dir /course/drces36
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; set -e; cd /course/drces36
openssl req -x509 -newkey rsa:2048 -nodes -days 5 -subj /CN=billing.internal -keyout /dev/null -out mystery.crt 2>/dev/null'
