source /questions/_shared/learn.sh
fresh_ns rb03
fresh_dir /course/rb03
kubectl delete clusterrolebinding,clusterrole kubedrill-node-reader --ignore-not-found
kubectl -n rb03 create serviceaccount bot
