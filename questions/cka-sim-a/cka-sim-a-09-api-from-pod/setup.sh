source /questions/_shared/learn.sh
fresh_ns project-falcon
fresh_dir /course/sim-a/9
kubectl -n project-falcon create serviceaccount vault-viewer
kubectl -n project-falcon create role vault-viewer --verb=get,list --resource=secrets
kubectl -n project-falcon create rolebinding vault-viewer --role=vault-viewer --serviceaccount=project-falcon:vault-viewer
kubectl -n project-falcon create secret generic falcon-db --from-literal=token=lab-only
