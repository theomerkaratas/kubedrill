source /questions/_shared/learn.sh
t1() { on "$CONTROLPLANE" 'grep -Eq -- "kube-apiserver" /course/ax21/images.txt'; }
check "images.txt lists kube-apiserver" t1
t2() { on "$CONTROLPLANE" 'grep -Eq -- "etcd" /course/ax21/images.txt'; }
check "images.txt lists etcd" t2
