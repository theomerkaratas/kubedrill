source /questions/_shared/exam.sh
run "nodes is listed, pods is not" 'grep -qx nodes /course/api/38/cluster-scoped.txt && ! grep -qx pods /course/api/38/cluster-scoped.txt'
