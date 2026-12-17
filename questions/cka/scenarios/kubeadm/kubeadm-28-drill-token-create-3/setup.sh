source /questions/_shared/learn.sh
fresh_ns drkum28
fresh_dir /course/drkum28
kubectl -n kube-system delete secret bootstrap-token-drill3 --ignore-not-found
