source /questions/_shared/learn.sh
fresh_ns api08
fresh_dir /course/api08
kubectl -n api08 create serviceaccount curl
kubectl -n api08 create role curl --verb=get,list,create,update,patch,delete --resource=pods,pods/log,configmaps,deployments.apps,deployments.apps/scale
kubectl -n api08 create rolebinding curl --role=curl --serviceaccount=api08:curl
kubectl -n api08 create token curl --duration=24h | put /course/api08/token
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: keep, namespace: api08}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - {name: app, image: "busybox:1.36", command: [sh, -c, "echo ready; sleep 1d"]}
EOF
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: remove-me, namespace: api08}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - {name: app, image: "busybox:1.36", command: [sh, -c, "echo ready; sleep 1d"]}
EOF
kubectl -n api08 wait --for=condition=Ready pod --all --timeout=180s
