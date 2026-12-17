source /questions/_shared/learn.sh
fresh_ns api02
fresh_dir /course/api02
kubectl -n api02 create serviceaccount curl
kubectl -n api02 create role curl --verb=get,list,create,update,patch,delete --resource=pods,pods/log,configmaps,deployments.apps,deployments.apps/scale
kubectl -n api02 create rolebinding curl --role=curl --serviceaccount=api02:curl
kubectl -n api02 create token curl --duration=24h | put /course/api02/token
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: alpha, namespace: api02}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - {name: app, image: "busybox:1.36", command: [sh, -c, "echo ready; sleep 1d"]}
EOF
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: bravo, namespace: api02}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - {name: app, image: "busybox:1.36", command: [sh, -c, "echo ready; sleep 1d"]}
EOF
kubectl -n api02 wait --for=condition=Ready pod --all --timeout=180s
