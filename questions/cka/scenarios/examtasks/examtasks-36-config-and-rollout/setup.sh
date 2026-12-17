source /questions/_shared/exam.sh
fresh_ns examtasks-36
kubectl -n examtasks-36 create configmap greeter-conf --from-literal=GREETING=hello
kubectl -n examtasks-36 create deployment greeter --image=nginx:1.27-alpine
kubectl -n examtasks-36 set env deployment greeter --from=configmap/greeter-conf
