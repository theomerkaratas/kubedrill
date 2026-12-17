source /questions/_shared/exam.sh
run "It contains gitVersion" 'grep -q gitVersion /course/api/39/version.json'
