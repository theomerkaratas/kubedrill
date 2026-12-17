source /questions/_shared/learn.sh
fresh_ns drkum29
fresh_dir /course/drkum29
kubectl -n kube-system delete secret bootstrap-token-drill4 --ignore-not-found
