source /questions/_shared/exam.sh
fresh_ns services-37
kubectl -n services-37 create service clusterip shop --tcp=80:80
