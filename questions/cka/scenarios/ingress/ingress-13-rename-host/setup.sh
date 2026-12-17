source /questions/_shared/learn.sh
fresh_ns ig13
fresh_dir /course/ig13
kubectl -n ig13 create ingress site --rule='www.example.org/*=web:80'
