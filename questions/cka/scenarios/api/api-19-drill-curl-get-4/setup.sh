source /questions/_shared/learn.sh
fresh_ns drapi19
fresh_dir /course/drapi19
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; set -e; cd /course/drapi19
awk "/client-certificate-data/{print \$2}" /etc/kubernetes/admin.conf | base64 -d > admin.crt
awk "/client-key-data/{print \$2}" /etc/kubernetes/admin.conf | base64 -d > admin.key'
kubectl -n drapi19 create configmap fruits --from-literal=value=quince
