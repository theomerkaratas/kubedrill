source /questions/_shared/learn.sh
fresh_ns project-stork
fresh_dir /course/sim-c/9
kubectl -n project-stork create serviceaccount pod-viewer
kubectl -n project-stork create role pod-viewer --verb=get,list --resource=pods
kubectl -n project-stork create rolebinding pod-viewer --role=pod-viewer --serviceaccount=project-stork:pod-viewer
