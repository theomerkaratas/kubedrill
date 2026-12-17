source /questions/_shared/exam.sh
run "Only the stage context" '[ "$(kubectl config --kubeconfig=/course/kubeconfig-28/contractor get-contexts -o name)" = stage ]'
run "With a usable token" 'grep -q lab-token-bora /course/kubeconfig-28/contractor'
run "Without ada" '! grep -q ada /course/kubeconfig-28/contractor'
