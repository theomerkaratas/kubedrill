source /questions/_shared/exam.sh
run "prod is current" '[ "$(kubectl config --kubeconfig /course/kubeconfig/32/config current-context)" = prod ]'
