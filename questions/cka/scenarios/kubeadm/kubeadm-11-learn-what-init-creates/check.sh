source /questions/_shared/learn.sh
listed() { [ "$(on "$CONTROLPLANE" 'sort /course/ka11/components.txt | xargs')" = "etcd kube-apiserver kube-controller-manager kube-scheduler" ]; }
check "components.txt lists the four control plane components" listed
