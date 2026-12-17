source /questions/_shared/exam.sh
run "The right Deployments are listed" '[ "$(grep -v "^ *$" /course/config-35/users | tr -d " ")" = "$(printf "billing\nexports")" ]'
