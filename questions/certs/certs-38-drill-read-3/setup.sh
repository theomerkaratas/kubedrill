source /questions/_shared/learn.sh
fresh_ns drces38
fresh_dir /course/drces38
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; set -e; cd /course/drces38
openssl req -x509 -newkey rsa:2048 -nodes -days 5 -subj /CN=registry.corp -keyout /dev/null -out mystery.crt 2>/dev/null'
