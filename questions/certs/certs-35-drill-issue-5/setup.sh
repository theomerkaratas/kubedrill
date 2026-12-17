source /questions/_shared/learn.sh
fresh_ns drces35
fresh_dir /course/drces35
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; set -e; cd /course/drces35
openssl req -x509 -newkey rsa:2048 -nodes -days 365 -subj /CN=drill-ca -keyout ca.key -out ca.crt 2>/dev/null'
