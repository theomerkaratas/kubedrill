source /questions/_shared/exam.sh
run "The answer is correct" '[ "$(tr -d "[:space:]" < /course/ingress-34/backend)" = ix-b/payments-v2 ]'
