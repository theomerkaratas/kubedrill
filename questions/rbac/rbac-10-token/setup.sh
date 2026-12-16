source /questions/_shared/learn.sh
fresh_ns rb10
fresh_dir /course/rb10
kubectl -n rb10 create serviceaccount bot
