source /questions/_shared/exam.sh
run "Only lale is left" '[ "$(kubectl config --kubeconfig /course/kubeconfig/36/config view -o jsonpath="{.users[*].name}")" = lale ]'
