source /questions/_shared/learn.sh
fresh_ns rb02
fresh_dir /course/rb02
kubectl -n rb02 create serviceaccount bot
