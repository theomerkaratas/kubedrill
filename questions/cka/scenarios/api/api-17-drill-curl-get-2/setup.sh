source /questions/_shared/learn.sh
fresh_ns drapi17
fresh_dir /course/drapi17
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; set -e; cd /course/drapi17
awk "/client-certificate-data/{print \$2}" /etc/kubernetes/admin.conf | base64 -d > admin.crt
awk "/client-key-data/{print \$2}" /etc/kubernetes/admin.conf | base64 -d > admin.key'
kubectl -n drapi17 create configmap cities --from-literal=value=izmir
