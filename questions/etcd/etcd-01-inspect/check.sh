source /questions/_shared/etcd.sh
file_is() { [ "$(cp_run "tr -d '[:space:]' < /course/etcd1/$1")" = "$2" ]; }
image=$(kubectl -n kube-system get pod "etcd-$CONTROLPLANE" -o jsonpath='{.spec.containers[0].image}')
check "data-dir.txt contains the data directory" file_is data-dir.txt /var/lib/etcd
check "cert.txt contains the path of the server certificate" file_is cert.txt /etc/kubernetes/pki/etcd/server.crt
check "image.txt contains the image of etcd" file_is image.txt "$image"
