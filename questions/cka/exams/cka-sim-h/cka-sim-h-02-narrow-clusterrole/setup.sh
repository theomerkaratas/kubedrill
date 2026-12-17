source /questions/_shared/exam.sh
kubectl delete clusterrolebinding h-inventory-binding --ignore-not-found
kubectl delete clusterrole h-inventory-role --ignore-not-found
fresh_ns h-inventory
kubectl -n h-inventory create serviceaccount inventory-bot
kubectl create clusterrole h-inventory-role --verb=get,list,watch,delete --resource=namespaces,pods,configmaps
kubectl create clusterrolebinding h-inventory-binding --clusterrole=h-inventory-role --serviceaccount=h-inventory:inventory-bot
