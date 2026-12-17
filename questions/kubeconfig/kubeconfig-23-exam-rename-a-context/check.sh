source /questions/_shared/exam.sh
run "The new name exists" 'kubectl config --kubeconfig=/course/kubeconfig-23/config get-contexts -o name | grep -qx staging-frankfurt'
run "The old name is gone" '! kubectl config --kubeconfig=/course/kubeconfig-23/config get-contexts -o name | grep -qx stage'
