source /questions/_shared/exam.sh
run "Exactly the two errors" '[ "$(wc -l < /course/monitoring/37/errors.txt | xargs)" = 2 ] && grep -q "disk quota" /course/monitoring/37/errors.txt && grep -q "cache miss" /course/monitoring/37/errors.txt'
