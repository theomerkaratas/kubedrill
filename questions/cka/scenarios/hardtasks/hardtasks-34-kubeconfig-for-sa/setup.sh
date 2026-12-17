source /questions/_shared/exam.sh
fresh_ns hardtasks-34
fresh_dir /course/hardtasks/34
kubectl -n hardtasks-34 create sa deployer
kubectl -n hardtasks-34 create role pods --verb=list --resource=pods
kubectl -n hardtasks-34 create rolebinding pods --role=pods --serviceaccount=hardtasks-34:deployer
