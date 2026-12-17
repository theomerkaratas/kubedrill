source /questions/_shared/exam.sh
run "It was a server dry run" 'grep -q "server dry run" /course/api/41/result.txt'
gone "Nothing was created" api-41 pod/maybe
