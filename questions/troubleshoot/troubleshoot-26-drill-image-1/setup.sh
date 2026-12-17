source /questions/_shared/learn.sh
fresh_ns drtrt26
fresh_dir /course/drtrt26
kubectl -n drtrt26 create deployment web --image=nginx:1.27-alpnie
