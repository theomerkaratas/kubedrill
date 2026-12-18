source /questions/_shared/exam.sh
fresh_ns ckad-ingress-create
fresh_dir /course/ckad/ingress-create
kubectl -n ckad-ingress-create create service clusterip web --tcp=80:80
kubectl -n ckad-ingress-create create service clusterip api --tcp=8080:8080
