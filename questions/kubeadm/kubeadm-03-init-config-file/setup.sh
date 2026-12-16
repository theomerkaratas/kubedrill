source /questions/_shared/nodes.sh
new_node kube-new
docker exec -i kube-new sh -c 'cat > /root/kubeadm-config.yaml' <<'EOF'
apiVersion: kubeadm.k8s.io/v1beta4
kind: ClusterConfiguration
kubernetesVersion: v1.35.0
clusterName: kubernetes
networking:
  dnsDomain: cluster.local
  serviceSubnet: 10.96.0.0/12
  podSubnet: 10.244.0.0/16
EOF
