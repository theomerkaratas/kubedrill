source /questions/_shared/learn.sh
fresh_ns rb15
fresh_dir /course/rb15
kubectl -n rb15 create role reader --verb=get --resource=configmaps
kubectl -n rb15 create role cleaner --verb=delete --resource=secrets
kubectl -n rb15 create rolebinding onboarding --role=reader --user=intern
kubectl -n rb15 create rolebinding temporary-fix --role=cleaner --user=intern
kubectl -n rb15 create rolebinding ops --role=cleaner --user=oncall
