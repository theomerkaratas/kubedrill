source /questions/_shared/learn.sh
fresh_ns drces40
fresh_dir /course/drces40
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; set -e; cd /course/drces40
openssl req -x509 -newkey rsa:2048 -nodes -days 5 -subj /CN=metrics.lab -keyout /dev/null -out mystery.crt 2>/dev/null'
