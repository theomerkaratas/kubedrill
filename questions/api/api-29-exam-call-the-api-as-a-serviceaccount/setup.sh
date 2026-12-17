source /questions/_shared/exam.sh
fresh_ns px-bot
fresh_dir /course/api-29
node_sh <<'KUBEDRILL_SETUP'
kubectl -n px-bot create sa lister
kubectl -n px-bot create role lister --verb=list --resource=configmaps
kubectl -n px-bot create rolebinding lister --role=lister --serviceaccount=px-bot:lister
kubectl -n px-bot create configmap release-notes --from-literal=v=1
KUBEDRILL_SETUP
