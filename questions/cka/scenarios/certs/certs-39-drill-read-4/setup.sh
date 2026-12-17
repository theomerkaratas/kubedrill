source /questions/_shared/learn.sh
fresh_ns drces39
fresh_dir /course/drces39
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; set -e; cd /course/drces39
openssl req -x509 -newkey rsa:2048 -nodes -days 5 -subj /CN=vault.dev -keyout /dev/null -out mystery.crt 2>/dev/null'
