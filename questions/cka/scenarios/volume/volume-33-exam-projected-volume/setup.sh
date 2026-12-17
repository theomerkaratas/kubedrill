source /questions/_shared/exam.sh
fresh_ns vx-app
fresh_dir /course/volume-33
node_sh <<'KUBEDRILL_SETUP'
kubectl -n vx-app create configmap app-conf --from-literal=settings.ini=mode=fast
kubectl -n vx-app create secret generic app-cred --from-literal=token=t0p
KUBEDRILL_SETUP
