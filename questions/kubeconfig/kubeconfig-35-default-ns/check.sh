source /questions/_shared/exam.sh
run "Namespace payments" '[ "$(kubectl config --kubeconfig /course/kubeconfig/35/config view -o jsonpath="{.contexts[0].context.namespace}")" = payments ]'
