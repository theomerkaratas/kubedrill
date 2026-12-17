source /questions/_shared/exam.sh
fresh_ns rbac-43
fresh_dir /course/rbac/43
kubectl -n rbac-43 create sa probe
