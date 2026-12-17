source /questions/_shared/exam.sh
fresh_ns volume-40
kubectl -n volume-40 create configmap site --from-literal=index.html=drill-page --from-literal=notes.txt=internal
