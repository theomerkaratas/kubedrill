source /questions/_shared/exam.sh
F=/course/sim-e/7/kubeadm.yaml
run "kubeadm accepts the file" "kubeadm config validate --config $F"
run "Advertise address 10.20.0.10" "grep -Eq 'advertiseAddress: *\"?10.20.0.10' $F"
run "Bind port 7443" "grep -Eq 'bindPort: *7443' $F"
run "Cluster name warehouse" "grep -Eq '^clusterName: *\"?warehouse' $F"
run "Version v1.35.0" "grep -Eq '^kubernetesVersion: *\"?v1.35.0' $F"
run "Pod subnet 172.20.0.0/16" "grep -Eq 'podSubnet: *\"?172.20.0.0/16' $F"
run "DNS domain warehouse.local" "grep -Eq 'dnsDomain: *\"?warehouse.local' $F"
