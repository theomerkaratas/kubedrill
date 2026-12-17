source /questions/_shared/exam.sh
check "The container is identified" file_is /course/sim-d/5/container gateway
run "Both error lines are saved" 'grep -q "payment 4411 declined" /course/sim-d/5/errors && grep -q "payment 4412 timed out" /course/sim-d/5/errors'
run "Nothing but error lines is saved" '[ -s /course/sim-d/5/errors ] && ! grep -v ERROR /course/sim-d/5/errors | grep -q .'
