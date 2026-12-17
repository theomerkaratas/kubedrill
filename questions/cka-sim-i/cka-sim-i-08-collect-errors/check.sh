source /questions/_shared/exam.sh
run "Exactly the three ERROR lines are saved" 'want=$(kubectl -n i-import logs importer | grep "^ERROR"); [ -n "$want" ] && [ "$(cat /course/sim-i/8/errors.log)" = "$want" ]'
