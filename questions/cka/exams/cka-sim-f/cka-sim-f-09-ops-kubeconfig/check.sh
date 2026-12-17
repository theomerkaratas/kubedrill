source /questions/_shared/exam.sh
run "kubectl works with the file" 'kubectl --kubeconfig /course/sim-f/9/ops.kubeconfig --request-timeout=5s get nodes'
