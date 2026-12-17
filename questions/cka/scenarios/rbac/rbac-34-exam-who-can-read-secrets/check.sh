source /questions/_shared/exam.sh
run "The answer is correct" '[ "$(tr -d "[:space:]" < /course/rbac-34/answer)" = backup ]'
