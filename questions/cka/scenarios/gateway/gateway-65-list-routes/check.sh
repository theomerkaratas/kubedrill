source /questions/_shared/exam.sh
run "one and three" '[ "$(sort /course/gateway/65/routes.txt | xargs)" = "one three" ]'
