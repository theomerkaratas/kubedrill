source /questions/_shared/learn.sh
fresh_ns rb04
fresh_dir /course/rb04
kubectl -n rb04 create serviceaccount bot
