source /questions/_shared/learn.sh
fresh_ns ig08
fresh_dir /course/ig08
kubectl -n ig08 create ingress legacy --rule='old.example.com/app*=app:80'
