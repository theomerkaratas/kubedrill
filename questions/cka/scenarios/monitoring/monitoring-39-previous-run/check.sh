source /questions/_shared/exam.sh
run "The crash log is saved" 'grep -q "lost connection to queue" /course/monitoring/39/before.txt'
