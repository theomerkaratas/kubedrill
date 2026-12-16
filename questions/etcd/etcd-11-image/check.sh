source /questions/_shared/learn.sh
im() { file_is /course/et11/image.txt "$(on "$CONTROLPLANE" "grep -m1 'image:' /etc/kubernetes/manifests/etcd.yaml" | awk '{print $2}')"; }
check "image.txt has the etcd image" im
