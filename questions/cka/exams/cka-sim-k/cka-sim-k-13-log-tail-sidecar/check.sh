source /questions/_shared/exam.sh
like "tailer exists" k-search pod/search-app '{.spec.containers[*].name}' tailer
run "The manifest file contains tailer" 'grep -q tailer /course/sim-k/13/search-app.yaml'
soon "tailer prints the application log" 'kubectl -n k-search logs search-app -c tailer --tail=20 | grep -q "query served"'
