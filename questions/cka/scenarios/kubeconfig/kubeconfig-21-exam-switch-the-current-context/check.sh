source /questions/_shared/exam.sh
run "Current context is prod" '[ "$(kubectl config --kubeconfig=/course/kubeconfig-21/config current-context)" = prod ]'
