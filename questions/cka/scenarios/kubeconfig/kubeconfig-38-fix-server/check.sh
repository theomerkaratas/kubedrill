source /questions/_shared/exam.sh
run "It works" 'kubectl --kubeconfig /course/kubeconfig/38/admin.conf --request-timeout=5s get nodes'
