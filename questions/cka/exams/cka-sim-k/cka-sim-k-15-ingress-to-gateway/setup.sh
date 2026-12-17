source /questions/_shared/exam.sh
gateway_crds
fresh_ns k-gateway; fresh_ns k-partner
kubectl -n k-partner create service clusterip partner-svc --tcp=80:80
kubectl -n k-partner create ingress partner-ingress --rule='/*=partner-svc:80'
