source /questions/_shared/learn.sh
fresh_ns api03
fresh_dir /course/api03
kubectl -n api03 create serviceaccount curl
kubectl -n api03 create role curl --verb=get,list,create,update,patch,delete --resource=pods,pods/log,configmaps,deployments.apps,deployments.apps/scale
kubectl -n api03 create rolebinding curl --role=curl --serviceaccount=api03:curl
kubectl -n api03 create token curl --duration=24h | put /course/api03/token
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: alpha, namespace: api03}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - {name: app, image: "busybox:1.36", command: [sh, -c, "echo ready; sleep 1d"]}
EOF
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: bravo, namespace: api03}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - {name: app, image: "busybox:1.36", command: [sh, -c, "echo ready; sleep 1d"]}
EOF
kubectl -n api03 wait --for=condition=Ready pod --all --timeout=180s
