source /questions/_shared/exam.sh
run "The version is correct" '[ "$(tr -d "[:space:]" < /course/api-30/version)" = v2 ]'
