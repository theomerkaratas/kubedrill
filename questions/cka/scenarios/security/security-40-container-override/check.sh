source /questions/_shared/exam.sh
soon "a is 1500 and b is 2500" '[ "$(kubectl -n security-40 exec mixed -c a -- id -u) $(kubectl -n security-40 exec mixed -c b -- id -u)" = "1500 2500" ]'
