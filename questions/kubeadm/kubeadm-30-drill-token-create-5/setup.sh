source /questions/_shared/learn.sh
fresh_ns drkum30
fresh_dir /course/drkum30
kubectl -n kube-system delete secret bootstrap-token-drill5 --ignore-not-found
