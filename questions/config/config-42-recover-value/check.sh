source /questions/_shared/exam.sh
run "The token is decoded" '[ "$(cat /course/config/42/token.txt)" = tk_9f31c7 ]'
