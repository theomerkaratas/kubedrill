source /questions/_shared/learn.sh
fresh_ns drapi22
fresh_dir /course/drapi22
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; set -e; cd /course/drapi22
awk "/client-certificate-data/{print \$2}" /etc/kubernetes/admin.conf | base64 -d > admin.crt
awk "/client-key-data/{print \$2}" /etc/kubernetes/admin.conf | base64 -d > admin.key'
kubectl -n drapi22 create secret generic stale
