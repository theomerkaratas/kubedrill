source /questions/_shared/exam.sh
fresh_ns ckad-rbac-role
fresh_dir /course/ckad/rbac-role
kubectl -n ckad-rbac-role create serviceaccount deployer
