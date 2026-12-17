source /questions/_shared/learn.sh
check "forward.txt shows that forwarding is on" file_is /course/nn10/forward.txt 'net.ipv4.ip_forward=1'
