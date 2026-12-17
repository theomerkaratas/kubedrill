source /questions/_shared/exam.sh
run "User ci has the token" '[ "$(kubectl config --kubeconfig /course/kubeconfig/39/config view --raw -o jsonpath="{.users[?(@.name==\"ci\")].user.token}")" = abc123def ]'
run "Context ci uses it" '[ "$(kubectl config --kubeconfig /course/kubeconfig/39/config view -o jsonpath="{.contexts[?(@.name==\"ci\")].context.user}")" = ci ]'
