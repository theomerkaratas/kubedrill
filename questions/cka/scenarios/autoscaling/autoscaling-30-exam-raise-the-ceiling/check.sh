source /questions/_shared/exam.sh
run "The old value was recorded" '[ "$(tr -d "[:space:]" < /course/autoscaling-30/old-max)" = 6 ]'
eq "New maximum" ux-bf hpa/basket '{.spec.maxReplicas}' 15
