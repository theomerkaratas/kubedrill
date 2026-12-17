source /questions/_shared/learn.sh
fresh_ns drces32
fresh_dir /course/drces32
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; set -e; cd /course/drces32
openssl req -x509 -newkey rsa:2048 -nodes -days 365 -subj /CN=drill-ca -keyout ca.key -out ca.crt 2>/dev/null'
