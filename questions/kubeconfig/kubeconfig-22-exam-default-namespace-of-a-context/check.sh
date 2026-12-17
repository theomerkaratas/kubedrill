source /questions/_shared/exam.sh
run "prod uses payments" "kubectl config --kubeconfig=/course/kubeconfig-22/config view -o jsonpath='{.contexts[?(@.name==\"prod\")].context.namespace}' | grep -qx payments"
