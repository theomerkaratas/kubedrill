source /questions/_shared/exam.sh
run "It is a PodList" 'grep -q "\"kind\": *\"PodList\"" /course/api/45/pods.json'
