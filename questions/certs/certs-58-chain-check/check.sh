source /questions/_shared/exam.sh
run "It is two.crt" '[ "$(xargs < /course/certs/58/rogue.txt)" = two.crt ]'
