source /questions/_shared/exam.sh
fresh_ns api-45
fresh_dir /course/api/45
kubectl -n api-45 create sa caller
kubectl -n api-45 create role pods --verb=list --resource=pods
kubectl -n api-45 create rolebinding pods --role=pods --serviceaccount=api-45:caller
