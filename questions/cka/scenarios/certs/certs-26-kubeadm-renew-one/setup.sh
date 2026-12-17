source /questions/_shared/learn.sh
fresh_ns ct26
fresh_dir /course/ct26
on "$CONTROLPLANE" 'set -e; cd /course/ct26
kubeadm init phase certs all --cert-dir /course/ct26/pki --kubernetes-version v1.35.0
cat > cfg.yaml <<EOF
apiVersion: kubeadm.k8s.io/v1beta4
kind: ClusterConfiguration
kubernetesVersion: v1.35.0
certificatesDir: /course/ct26/pki
EOF
openssl x509 -in pki/apiserver.crt -noout -serial > .apiserver
openssl x509 -in pki/front-proxy-client.crt -noout -serial > .front'
