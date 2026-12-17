source /questions/_shared/exam.sh
run "Listing Pods works with the file" 'kubectl --kubeconfig /course/hardtasks/34/deployer.conf get pods -n hardtasks-34'
run "It is not an admin kubeconfig" '! kubectl --kubeconfig /course/hardtasks/34/deployer.conf get nodes'
