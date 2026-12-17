source /questions/_shared/learn.sh
fresh_ns cf14
fresh_dir /course/cf14
kubectl -n cf14 create secret generic key --from-literal=id_rsa=not-a-real-key
