source /questions/_shared/exam.sh
fresh_ns ingress-40
kubectl -n ingress-40 create service clusterip store --tcp=8088:80
kubectl -n ingress-40 create ingress store --rule='/*=store:80'
