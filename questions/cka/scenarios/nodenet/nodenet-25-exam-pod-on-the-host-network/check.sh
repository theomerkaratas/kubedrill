source /questions/_shared/exam.sh
eq "Host network" yx-host pod/sniffer '{.spec.hostNetwork}' true
eq "Cluster DNS" yx-host pod/sniffer '{.spec.dnsPolicy}' ClusterFirstWithHostNet
