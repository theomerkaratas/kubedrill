source /questions/_shared/exam.sh
fresh_ns config-43
kubectl -n config-43 create configmap public --from-literal=CITY=ankara
kubectl -n config-43 create secret generic private --from-literal=PIN=4410
