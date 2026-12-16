source /questions/_shared/learn.sh
fresh_ns rb07
fresh_dir /course/rb07
kubectl delete clusterrolebinding,clusterrole kubedrill-temp-admin --ignore-not-found
kubectl -n rb07 create serviceaccount bot
kubectl create clusterrolebinding kubedrill-temp-admin --clusterrole=cluster-admin --serviceaccount=rb07:bot
