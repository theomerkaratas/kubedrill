source /questions/_shared/learn.sh
t() { file_is /course/nn03/mac.txt "$(on "$CONTROLPLANE" 'cat /sys/class/net/eth0/address')"; }
check "mac.txt has the MAC address of eth0" t
