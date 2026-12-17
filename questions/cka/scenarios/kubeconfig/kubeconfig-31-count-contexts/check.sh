source /questions/_shared/exam.sh
run "All three" '[ "$(sort /course/kubeconfig/31/contexts.txt | xargs)" = "dev prod qa" ]'
