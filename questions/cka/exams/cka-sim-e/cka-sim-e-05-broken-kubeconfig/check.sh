source /questions/_shared/exam.sh
run "kubectl works with the file" 'kubectl --kubeconfig /course/sim-e/5/kubeconfig --request-timeout=5s get nodes'
