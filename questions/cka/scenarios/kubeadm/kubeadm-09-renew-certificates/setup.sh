on "$CONTROLPLANE" 'rm -rf /course/kubeadm-09 && mkdir -p /course/kubeadm-09
  openssl x509 -noout -serial -in /etc/kubernetes/pki/apiserver.crt > /var/lib/cka-lab-apiserver-serial'
