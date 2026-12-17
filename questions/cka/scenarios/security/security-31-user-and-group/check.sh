source /questions/_shared/exam.sh
soon "id says 2000 3000" '[ "$(kubectl -n security-31 exec ids -- id -u) $(kubectl -n security-31 exec ids -- id -g)" = "2000 3000" ]'
