source /questions/_shared/learn.sh
t() { file_is /course/nn07/cni.txt "$(on "$CONTROLPLANE" 'ls /etc/cni/net.d | head -1')"; }
check "cni.txt has the config file name" t
