source /questions/_shared/learn.sh
t() { file_is /course/nn04/gateway.txt "$(on "$CONTROLPLANE" 'ip route show default | cut -d" " -f3 | head -1')"; }
check "gateway.txt has the default gateway" t
