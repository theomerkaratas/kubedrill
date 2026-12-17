source /questions/_shared/exam.sh
run "It is the Namespace as JSON" 'grep -q "\"kind\":\"Namespace\"" /course/api/36/ns.json && grep -q "\"name\":\"api-36\"" /course/api/36/ns.json'
