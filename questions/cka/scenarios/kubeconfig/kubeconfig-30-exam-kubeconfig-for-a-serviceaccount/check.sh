source /questions/_shared/exam.sh
run "User auditor has the token" "kubectl config --kubeconfig=/course/kubeconfig-30/config view --raw -o jsonpath='{.users[?(@.name==\"auditor\")].user.token}' | grep -qx lab-token-audit"
run "Context audit uses it" "kubectl config --kubeconfig=/course/kubeconfig-30/config view -o jsonpath='{.contexts[?(@.name==\"audit\")].context.user}' | grep -qx auditor"
