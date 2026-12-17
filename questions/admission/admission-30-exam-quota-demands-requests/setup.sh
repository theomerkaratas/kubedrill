source /questions/_shared/exam.sh
fresh_ns jx-strict
fresh_dir /course/admission-30
node_sh <<'KUBEDRILL_SETUP'
kubectl -n jx-strict create quota compute --hard=requests.cpu=1
sleep 3
kubectl -n jx-strict create deploy feed --image=nginx:1.27-alpine
KUBEDRILL_SETUP
