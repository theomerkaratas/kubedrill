source /questions/_shared/exam.sh
fresh_ns rx-sec
fresh_dir /course/rbac-34
node_sh <<'KUBEDRILL_SETUP'
for s in web backup metrics; do kubectl -n rx-sec create sa $s; done
kubectl -n rx-sec create role r1 --verb=get,list --resource=configmaps
kubectl -n rx-sec create role r2 --verb=get,list --resource=secrets
kubectl -n rx-sec create rolebinding b1 --role=r1 --serviceaccount=rx-sec:web
kubectl -n rx-sec create rolebinding b2 --role=r2 --serviceaccount=rx-sec:backup
kubectl -n rx-sec create rolebinding b3 --role=r1 --serviceaccount=rx-sec:metrics
KUBEDRILL_SETUP
