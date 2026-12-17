source /questions/_shared/learn.sh
fresh_ns api09
fresh_dir /course/api09
kubectl -n api09 create serviceaccount curl
kubectl -n api09 create role curl --verb=get,list,create,update,patch,delete --resource=pods,pods/log,configmaps,deployments.apps,deployments.apps/scale
kubectl -n api09 create rolebinding curl --role=curl --serviceaccount=api09:curl
kubectl -n api09 create token curl --duration=24h | put /course/api09/token
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: worker, namespace: api09}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - {name: app, image: "busybox:1.36", command: [sh, -c, "echo processed 4711 orders; sleep 1d"]}
EOF
kubectl -n api09 wait --for=condition=Ready pod --all --timeout=180s
sleep 3
