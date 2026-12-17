source /questions/_shared/exam.sh
run "ci can list Pods" 'kubectl auth can-i list pods -n rbac-42 --as=system:serviceaccount:rbac-42:ci'
