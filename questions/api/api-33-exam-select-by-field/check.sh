source /questions/_shared/exam.sh
run "Only the finished Pod is listed" '[ "$(cat /course/api-33/pods)" = pod/migrate ]'
