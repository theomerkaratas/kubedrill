source /questions/_shared/exam.sh
run "message is correct" '[ "$(tr -d "[:space:]" < /course/helm-96/message)" = bonjour ]'
run "app-version is correct" '[ "$(tr -d "[:space:]\"" < /course/helm-96/app-version)" = 7.3.1 ]'
