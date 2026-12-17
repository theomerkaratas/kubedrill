source /questions/_shared/learn.sh
fresh_ns ct23
fresh_dir /course/ct23
on "$CONTROLPLANE" 'set -e; cd /course/ct23
kubeadm init phase certs ca --cert-dir /course/ct23/pki --kubernetes-version v1.35.0'
