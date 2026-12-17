source /questions/_shared/learn.sh
fresh_ns drkum26
fresh_dir /course/drkum26
kubectl -n kube-system delete secret bootstrap-token-drill1 --ignore-not-found
