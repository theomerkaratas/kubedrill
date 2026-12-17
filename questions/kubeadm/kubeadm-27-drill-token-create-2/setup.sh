source /questions/_shared/learn.sh
fresh_ns drkum27
fresh_dir /course/drkum27
kubectl -n kube-system delete secret bootstrap-token-drill2 --ignore-not-found
