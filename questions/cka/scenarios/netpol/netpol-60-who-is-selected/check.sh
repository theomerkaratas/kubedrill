source /questions/_shared/exam.sh
run "Exactly ant, cat and elk" '[ "$(sort /course/netpol/60/pods.txt | xargs)" = "ant cat elk" ]'
