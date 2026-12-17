source /questions/_shared/exam.sh
fresh_ns config-39
kubectl -n config-39 create secret generic db --from-literal=password=old-pass
kubectl -n config-39 create deployment backend --image=nginx:1.27-alpine
kubectl -n config-39 set env deploy backend --from=secret/db --prefix=DB_
