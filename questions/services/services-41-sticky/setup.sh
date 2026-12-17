source /questions/_shared/exam.sh
fresh_ns services-41
kubectl -n services-41 create service clusterip app --tcp=80:80
