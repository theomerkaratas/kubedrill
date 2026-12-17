source /questions/_shared/learn.sh
fresh_ns drapi16
fresh_dir /course/drapi16
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; set -e; cd /course/drapi16
awk "/client-certificate-data/{print \$2}" /etc/kubernetes/admin.conf | base64 -d > admin.crt
awk "/client-key-data/{print \$2}" /etc/kubernetes/admin.conf | base64 -d > admin.key'
kubectl -n drapi16 create configmap colors --from-literal=value=teal
