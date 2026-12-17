source /questions/_shared/learn.sh
fresh_ns rb01
fresh_dir /course/rb01
kubectl -n rb01 create serviceaccount bot
