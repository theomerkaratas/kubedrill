source /questions/_shared/learn.sh
t() { on "$CONTROLPLANE" 'kubectl --kubeconfig /course/kc08/config --request-timeout=10s get nodes'; }
check "kubectl works with the file" t
