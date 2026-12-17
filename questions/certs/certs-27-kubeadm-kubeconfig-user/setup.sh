source /questions/_shared/learn.sh
fresh_ns ct27
fresh_dir /course/ct27
on "$CONTROLPLANE" 'set -e; cd /course/ct27
kubeadm init phase certs ca --cert-dir /course/ct27/pki --kubernetes-version v1.35.0
cat > cfg.yaml <<EOF
apiVersion: kubeadm.k8s.io/v1beta4
kind: ClusterConfiguration
kubernetesVersion: v1.35.0
certificatesDir: /course/ct27/pki
EOF'
