source /questions/_shared/learn.sh
fresh_ns drces31
fresh_dir /course/drces31
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; set -e; cd /course/drces31
openssl req -x509 -newkey rsa:2048 -nodes -days 365 -subj /CN=drill-ca -keyout ca.key -out ca.crt 2>/dev/null'
