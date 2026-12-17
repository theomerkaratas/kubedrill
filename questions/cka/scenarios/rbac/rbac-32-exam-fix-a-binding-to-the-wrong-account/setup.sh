source /questions/_shared/exam.sh
fresh_ns rx-bot
fresh_dir /course/rbac-32
node_sh <<'KUBEDRILL_SETUP'
kubectl -n rx-bot create sa notifier
kubectl -n rx-bot create role event-reader --verb=get,list --resource=events
kubectl -n rx-bot create rolebinding event-reader --role=event-reader --serviceaccount=default:notifier
KUBEDRILL_SETUP
