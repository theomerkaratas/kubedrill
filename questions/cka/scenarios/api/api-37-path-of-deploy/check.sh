source /questions/_shared/exam.sh
run "The path works and is right" 'p=$(xargs < /course/api/37/path.txt); [ "$p" = /apis/apps/v1/namespaces/api-37/deployments/web ] && kubectl get --raw "$p"'
