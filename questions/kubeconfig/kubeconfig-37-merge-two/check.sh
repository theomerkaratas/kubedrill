source /questions/_shared/exam.sh
run "Both contexts are in it" '[ "$(kubectl config --kubeconfig /course/kubeconfig/37/merged.conf get-contexts -o name | sort | xargs)" = "ctx-a ctx-b" ]'
