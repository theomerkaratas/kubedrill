source /questions/_shared/exam.sh
run "Pods are listed" 'grep -qx pods /course/api-26/resources'
run "Deployments are listed" 'grep -qx deployments.apps /course/api-26/resources'
run "Nodes are not listed" '! grep -qx nodes /course/api-26/resources'
