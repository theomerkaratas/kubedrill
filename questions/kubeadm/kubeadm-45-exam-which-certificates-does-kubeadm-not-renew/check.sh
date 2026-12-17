source /questions/_shared/exam.sh
run "The path is correct" 'grep -qx "/var/lib/kubelet/pki/kubelet-client-current.pem" /course/kubeadm-45/path'
run "The issuer is correct" '[ "$(cat /course/kubeadm-45/issuer)" = "$(openssl x509 -noout -issuer -in /var/lib/kubelet/pki/kubelet-client-current.pem)" ]'
