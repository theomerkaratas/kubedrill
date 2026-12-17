source /questions/_shared/exam.sh
run "values.yaml has the custom message" "grep -q 'message: invoice-v2' /course/helm-85/values.yaml"
run "values.yaml has only user-supplied values" "! grep -q repository /course/helm-85/values.yaml"
run "revision is 2" '[ "$(tr -d "[:space:]" < /course/helm-85/revision)" = 2 ]'
