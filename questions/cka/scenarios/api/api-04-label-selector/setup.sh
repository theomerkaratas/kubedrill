source /questions/_shared/learn.sh
fresh_ns api04
fresh_dir /course/api04
kubectl -n api04 create serviceaccount curl
kubectl -n api04 create role curl --verb=get,list,create,update,patch,delete --resource=pods,pods/log,configmaps,deployments.apps,deployments.apps/scale
kubectl -n api04 create rolebinding curl --role=curl --serviceaccount=api04:curl
kubectl -n api04 create token curl --duration=24h | put /course/api04/token
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: postgres-0, namespace: api04, labels: {tier: db}}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - {name: app, image: "busybox:1.36", command: [sh, -c, "echo ready; sleep 1d"]}
EOF
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: frontend-0, namespace: api04, labels: {tier: web}}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - {name: app, image: "busybox:1.36", command: [sh, -c, "echo ready; sleep 1d"]}
EOF
kubectl -n api04 wait --for=condition=Ready pod --all --timeout=180s
