source /questions/_shared/exam.sh
fresh_ns j-portal
kubectl -n j-portal create deployment portal-ui --image=nginx:1.27-alpine --replicas=3
kubectl -n j-portal set resources deployment portal-ui --requests=cpu=20m
