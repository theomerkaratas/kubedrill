source /questions/_shared/exam.sh
F=/course/examtasks/25/cluster.yaml
run "kubeadm accepts the file" "kubeadm config validate --config $F"
run "Cluster name is edge" "grep -Eq '^clusterName: *\"?edge\"?' $F"
run "Version is v1.35.0" "grep -Eq '^kubernetesVersion: *\"?v1.35.0' $F"
run "Pod subnet is 10.42.0.0/16" "grep -Eq 'podSubnet: *\"?10.42.0.0/16' $F"
run "Service subnet is 10.43.0.0/16" "grep -Eq 'serviceSubnet: *\"?10.43.0.0/16' $F"
run "Control plane endpoint is set" "grep -Eq '^controlPlaneEndpoint: *\"?edge-api.internal:6443' $F"
run "The image list is saved" "grep -q 'kube-apiserver:v1.35.0' /course/examtasks/25/images && grep -q etcd /course/examtasks/25/images"
