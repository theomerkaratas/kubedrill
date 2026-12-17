source /questions/_shared/exam.sh
run "Only staging exists" '[ "$(kubectl config --kubeconfig /course/kubeconfig/33/config get-contexts -o name)" = staging ]'
