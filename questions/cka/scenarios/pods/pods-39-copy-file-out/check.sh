source /questions/_shared/exam.sh
run "The contents are saved" 'grep -q "score 97.3" /course/pods/39/result.txt'
