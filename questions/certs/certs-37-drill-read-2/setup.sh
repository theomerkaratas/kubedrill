source /questions/_shared/learn.sh
fresh_ns drces37
fresh_dir /course/drces37
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; set -e; cd /course/drces37
openssl req -x509 -newkey rsa:2048 -nodes -days 5 -subj /CN=grafana.local -keyout /dev/null -out mystery.crt 2>/dev/null'
