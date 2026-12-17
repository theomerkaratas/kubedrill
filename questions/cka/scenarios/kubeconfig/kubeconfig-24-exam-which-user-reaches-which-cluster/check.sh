source /questions/_shared/exam.sh
run "The answer is correct" '[ "$(grep -v "^ *$" /course/kubeconfig-24/answer | tr -d " ")" = "$(printf "prod\nstage")" ]'
