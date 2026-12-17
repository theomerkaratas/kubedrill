source /questions/_shared/learn.sh
fresh_ns project-heron
fresh_dir /course/sim-b/9
kubectl -n project-heron create serviceaccount config-viewer
kubectl -n project-heron create role config-viewer --verb=get,list --resource=configmaps
kubectl -n project-heron create rolebinding config-viewer --role=config-viewer --serviceaccount=project-heron:config-viewer
kubectl -n project-heron create configmap heron-settings --from-literal=mode=lab
