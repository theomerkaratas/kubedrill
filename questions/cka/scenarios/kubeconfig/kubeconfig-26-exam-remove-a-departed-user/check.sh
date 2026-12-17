source /questions/_shared/exam.sh
run "User ada is gone" '! kubectl config --kubeconfig=/course/kubeconfig-26/config get-users | grep -qx ada'
run "Context dev is gone" '! kubectl config --kubeconfig=/course/kubeconfig-26/config get-contexts -o name | grep -qx dev'
run "bora is still there" 'kubectl config --kubeconfig=/course/kubeconfig-26/config get-users | grep -qx bora'
