source /questions/_shared/exam.sh
fresh_ns rx-audit
fresh_dir /course/rbac-31
node_sh <<'KUBEDRILL_SETUP'
kubectl -n rx-audit create sa reporter
kubectl -n rx-audit create role reporting --verb=get,list,delete --resource=pods
kubectl -n rx-audit create rolebinding reporting --role=reporting --serviceaccount=rx-audit:reporter
KUBEDRILL_SETUP
