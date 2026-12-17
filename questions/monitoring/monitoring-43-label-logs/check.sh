source /questions/_shared/exam.sh
run "Both logs are in the file" 'grep -q "hello from north" /course/monitoring/43/ring.txt && grep -q "hello from south" /course/monitoring/43/ring.txt'
