source /questions/_shared/exam.sh
F=/etc/sysctl.d/90-kubedrill.conf
run "ip_forward is persistent" "grep -Eq '^ *net.ipv4.ip_forward *= *1 *$' $F"
run "bridge-nf-call-iptables is persistent" "grep -Eq '^ *net.bridge.bridge-nf-call-iptables *= *1 *$' $F"
run "ip_forward is 1 right now" '[ "$(cat /proc/sys/net/ipv4/ip_forward)" = 1 ]'
