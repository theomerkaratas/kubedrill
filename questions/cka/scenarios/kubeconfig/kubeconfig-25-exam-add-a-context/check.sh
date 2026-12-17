source /questions/_shared/exam.sh
run "dr is right" "kubectl config --kubeconfig=/course/kubeconfig-25/config view -o jsonpath='{.contexts[?(@.name==\"dr\")].context}' | grep -q ankara"
run "Current context is unchanged" '[ "$(kubectl config --kubeconfig=/course/kubeconfig-25/config current-context)" = dev ]'
